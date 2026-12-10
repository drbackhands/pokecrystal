#!/usr/bin/env python3
"""Bake Polished Crystal's forest tiles into a pret tileset for Viridian Forest only.

Does not touch gfx/tilesets/forest.png (Ilex Forest).
"""
from __future__ import annotations

import os
import re
import shutil
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
TEMP = Path(os.environ.get("TEMP", "/tmp")) / "pc_vf"

PNG_SRC = TEMP / "forest.png"
ATTR_SRC = TEMP / "forest_attributes.bin"
META_SRC = TEMP / "forest_metatiles.bin"
COLL_SRC = TEMP / "forest_collision.asm"
MAP_SRC = TEMP / "ViridianForest.ablk"
CONST_SRC = ROOT / "constants" / "collision_constants.asm"

OUT_PNG = ROOT / "gfx" / "tilesets" / "viridian_forest.png"
OUT_META = ROOT / "data" / "tilesets" / "viridian_forest_metatiles.bin"
OUT_PAL = ROOT / "gfx" / "tilesets" / "viridian_forest_palette_map.asm"
OUT_COLL = ROOT / "data" / "tilesets" / "viridian_forest_collision.asm"
OUT_BLK = ROOT / "maps" / "ViridianForest.blk"

PAL_NAMES = ["GRAY", "RED", "GREEN", "WATER", "YELLOW", "BROWN", "ROOF", "TEXT"]
# Polished's forest "water" slot is a green/brown plant palette.
# pret's WATER slot is blue, so those trees render blue unless remapped.
PAL_REMAP = {3: 2}
NUM_OUT_TILES = 192
VRAM0_TILES = 96
NUM_BLOCKS = 151  # block ids 0..150

REMAP = {
    "VOID": "WALL",
    "LEDGE_LEFT": "HOP_LEFT",
    "LEDGE_RIGHT": "HOP_RIGHT",
    "LEDGE_UP": "HOP_UP",
    "LEDGE_DOWN": "HOP_DOWN",
    "LEDGE_DOWN_LEFT": "HOP_DOWN_LEFT",
    "LEDGE_DOWN_RIGHT": "HOP_DOWN_RIGHT",
    "LEDGE_UP_LEFT": "HOP_UP_LEFT",
    "LEDGE_UP_RIGHT": "HOP_UP_RIGHT",
    "TOP_WALL": "UP_WALL",
    "BOTTOM_WALL": "DOWN_WALL",
}


def extract_tile(im: Image.Image, idx: int) -> Image.Image:
    cols = im.width // 8
    x = (idx % cols) * 8
    y = (idx // cols) * 8
    if x + 8 > im.width or y + 8 > im.height:
        raise SystemExit(f"tile {idx} outside {im.size}")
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
    if blob_index < VRAM0_TILES:
        return blob_index
    return 0x80 + (blob_index - VRAM0_TILES)


def pret_collision_names() -> set[str]:
    names = set()
    for line in CONST_SRC.read_text(encoding="utf-8").splitlines():
        m = re.match(r"DEF COLL_([A-Z0-9_]+)\s+EQU", line)
        if m:
            names.add(m.group(1))
    return names


def main() -> None:
    im = as_grayscale(Image.open(PNG_SRC))
    meta = META_SRC.read_bytes()
    attr = ATTR_SRC.read_bytes()
    if len(attr) < NUM_BLOCKS * 16 or len(meta) < NUM_BLOCKS * 16:
        raise SystemExit(f"source too small meta={len(meta)} attr={len(attr)}")
    used = sorted(set(MAP_SRC.read_bytes()) | {0})
    if used[-1] >= NUM_BLOCKS:
        raise SystemExit(f"map uses block {used[-1]}")

    known = pret_collision_names()
    coll_lines = []
    for line in COLL_SRC.read_text(encoding="utf-8").splitlines():
        if "tilecoll" not in line:
            continue
        body = line.split(";", 1)[0]
        body = body.split("tilecoll", 1)[1]
        quads = [q.strip() for q in body.split(",")]
        if len(quads) != 4:
            raise SystemExit(f"bad collision line: {line}")
        fixed = []
        for name in quads:
            name = REMAP.get(name, name)
            if name not in known:
                raise SystemExit(f"unknown collision {name}")
            fixed.append(name)
        coll_lines.append(fixed)
        if len(coll_lines) == NUM_BLOCKS:
            break
    if len(coll_lines) != NUM_BLOCKS:
        raise SystemExit(f"only {len(coll_lines)} collision lines")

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
        blob_tiles.append(flip_tile(as_grayscale(extract_tile(im, src)), xflip, yflip))
        blob_pals.append(pal)
        return nid

    alloc(0, False, False, 0)
    new_meta = bytearray(NUM_BLOCKS * 16)
    for blk in used:
        off = blk * 16
        for i in range(16):
            a = attr[off + i]
            # Attribute bit 3 selects VRAM bank 1, 128 tiles later in the sheet.
            src = meta[off + i] + (128 if a & 0x08 else 0)
            pal = PAL_REMAP.get(a & 7, a & 7)
            blob_i = alloc(src, bool(a & 0x20), bool(a & 0x40), pal)
            new_meta[off + i] = meta_tile_id(blob_i)

    out = Image.new("L", (128, 96), 0)
    for idx, tile in enumerate(blob_tiles):
        x = (idx % 16) * 8
        y = (idx // 16) * 8
        out.paste(as_grayscale(tile), (x, y))
    vals = sorted(set(out.getdata()))
    if vals != [0, 85, 170, 255] and not set(vals) <= {0, 85, 170, 255}:
        raise SystemExit(f"unexpected grayscale values {vals}")

    out.save(OUT_PNG)
    OUT_META.write_bytes(new_meta)
    shutil.copyfile(MAP_SRC, OUT_BLK)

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

    coll_out = [
        "; Viridian Forest collision, baked from Polished forest tileset.",
        "; Ledges were renamed to pret HOP_* constants.",
    ]
    for i, quads in enumerate(coll_lines):
        coll_out.append(f"\ttilecoll {', '.join(quads)} ; {i:02x}")
    OUT_COLL.write_text("\n".join(coll_out) + "\n", encoding="utf-8")

    # Confirm the forest warps sit on a door or carpet.
    blk = MAP_SRC.read_bytes()
    width = 19
    warps = [(3, 5), (18, 47), (19, 47)]
    for x, y in warps:
        block = blk[(y // 2) * width + (x // 2)]
        quad = (y & 1) * 2 + (x & 1)
        kind = coll_lines[block][quad]
        print(f"warp ({x},{y}) block {block:#04x} {kind}")

    print(f"tiles used: {len(blob_tiles)} / {NUM_OUT_TILES}")
    print(f"blocks: {NUM_BLOCKS}, map blocks used: {len(used)}")
    print(f"wrote {OUT_PNG}")


if __name__ == "__main__":
    main()
