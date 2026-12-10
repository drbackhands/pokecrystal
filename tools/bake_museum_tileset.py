#!/usr/bin/env python3
"""Bake Polished Crystal museum flips/pals into a pret-sized tileset.

pret LoadTilesetGFX copies:
  blob[0:96]  -> VRAM0 tiles 0-95
  blob[96:192] -> VRAM1 tiles 0-95

Metatiles must reference VRAM1 graphics as tile IDs 128..223 (bit 7 set).
Attribute lookup uses the full ID; the map loader then clears bit 7.
"""
from __future__ import annotations

from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
TEMP = Path.home() / "AppData/Local/Temp/pc_museum"
if not TEMP.exists():
    TEMP = Path("/tmp/pc_museum")

PNG_SRC = TEMP / "gfx_tilesets_museum.png"
if not PNG_SRC.exists():
    PNG_SRC = ROOT / "gfx/tilesets/museum.png"
ATTR_SRC = TEMP / "data_tilesets_museum_attributes.bin"
META_SRC = TEMP / "data_tilesets_museum_metatiles.bin"
if not META_SRC.exists():
    META_SRC = ROOT / "data/tilesets/museum_metatiles.bin"
MAP1 = TEMP / "maps_PewterMuseumOfScience1F.ablk"
MAP2 = TEMP / "maps_PewterMuseumOfScience2F.ablk"

OUT_PNG = ROOT / "gfx/tilesets/museum.png"
OUT_META = ROOT / "data/tilesets/museum_metatiles.bin"
OUT_PAL = ROOT / "gfx/tilesets/museum_palette_map.asm"

PAL_NAMES = ["GRAY", "RED", "GREEN", "WATER", "YELLOW", "BROWN", "ROOF", "TEXT"]
NUM_OUT_TILES = 192
VRAM0_TILES = 96
NUM_BLOCKS = 117  # 0..116


def extract_tile(im: Image.Image, idx: int) -> Image.Image:
    cols = im.width // 8
    x = (idx % cols) * 8
    y = (idx // cols) * 8
    return im.crop((x, y, x + 8, y + 8))


def flip_tile(tile: Image.Image, xflip: bool, yflip: bool) -> Image.Image:
    if xflip:
        tile = tile.transpose(Image.FLIP_LEFT_RIGHT)
    if yflip:
        tile = tile.transpose(Image.FLIP_TOP_BOTTOM)
    return tile


def as_grayscale(im: Image.Image) -> Image.Image:
    if im.mode == "L":
        return im
    if im.mode == "P":
        return im.convert("RGB").convert("L")
    return im.convert("L")


def meta_tile_id(blob_index: int) -> int:
    """Blob index 0-95 -> tile 0-95; 96-191 -> tile 128-223."""
    if blob_index < VRAM0_TILES:
        return blob_index
    return 0x80 + (blob_index - VRAM0_TILES)


def main() -> None:
    im = as_grayscale(Image.open(PNG_SRC))
    meta = bytearray(META_SRC.read_bytes())
    attr = ATTR_SRC.read_bytes()
    used = sorted(set(MAP1.read_bytes()) | set(MAP2.read_bytes()) | {0})

    key_to_blob: dict[tuple[int, bool, bool, int], int] = {}
    blob_tiles: list[Image.Image] = []
    blob_pals: list[int] = []

    def alloc(src: int, xflip: bool, yflip: bool, pal: int) -> int:
        key = (src, xflip, yflip, pal)
        if key in key_to_blob:
            return key_to_blob[key]
        if len(blob_tiles) >= NUM_OUT_TILES:
            raise SystemExit(f"ran out of tile slots at {len(blob_tiles)}")
        nid = len(blob_tiles)
        key_to_blob[key] = nid
        tile = as_grayscale(extract_tile(im, src))
        blob_tiles.append(flip_tile(tile, xflip, yflip))
        blob_pals.append(pal)
        return nid

    alloc(0, False, False, 0)

    new_meta = bytearray(NUM_BLOCKS * 16)
    for blk in used:
        if blk >= NUM_BLOCKS:
            raise SystemExit(f"block {blk} exceeds trimmed table")
        off = blk * 16
        for i in range(16):
            a = attr[off + i]
            blob_i = alloc(
                meta[off + i],
                bool(a & 0x20),
                bool(a & 0x40),
                a & 7,
            )
            new_meta[off + i] = meta_tile_id(blob_i)

    out = Image.new("L", (128, 96), 0)
    for idx, tile in enumerate(blob_tiles):
        x = (idx % 16) * 8
        y = (idx // 16) * 8
        out.paste(as_grayscale(tile), (x, y))

    out.save(OUT_PNG)
    OUT_META.write_bytes(new_meta)

    # Palette map matching pret layout:
    # tiles 0-95 (vram0), 96-127 padding, 128-223 (vram1)
    pals_by_tile = [0] * 224
    for blob_i, pal in enumerate(blob_pals):
        pals_by_tile[meta_tile_id(blob_i)] = pal

    lines: list[str] = []

    def emit_tilepal(bank: int, start: int, count: int) -> None:
        for row in range(count // 16):
            names = [PAL_NAMES[pals_by_tile[start + row * 16 + col]] for col in range(16)]
            lines.append("\ttilepal %d, %s" % (bank, ", ".join(names)))

    emit_tilepal(0, 0, 96)
    lines.extend(["", "rept 16", "\tdb $ff", "endr", ""])
    emit_tilepal(1, 128, 96)

    OUT_PAL.write_text("\n".join(lines) + "\n", encoding="utf-8")

    n0 = sum(1 for t in new_meta if t < 0x80)
    n1 = sum(1 for t in new_meta if t >= 0x80)
    print(f"tiles used: {len(blob_tiles)} / {NUM_OUT_TILES}")
    print(f"metatile refs: vram0={n0} vram1={n1}")
    print(f"png mode={out.mode} vals={sorted(set(out.getdata()))}")
    print(f"wrote {OUT_PNG}")
    print(f"wrote {OUT_META}")
    print(f"wrote {OUT_PAL}")


if __name__ == "__main__":
    main()
