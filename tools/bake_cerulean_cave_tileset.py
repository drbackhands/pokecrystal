#!/usr/bin/env python3
"""Bake Polished's cave tiles used by Cerulean Cave into a pret tileset.

Does not modify the shared cave tileset.
"""
from __future__ import annotations

import os
import re
import shutil
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[1]
TEMP = Path(os.environ.get("TEMP", "/tmp")) / "pc_cc"

PNG_SRC = TEMP / "gfx__tilesets__cave.png"
ATTR_SRC = TEMP / "data__tilesets__cave_attributes.bin"
META_SRC = TEMP / "data__tilesets__cave_metatiles.bin"
COLL_SRC = TEMP / "data__tilesets__cave_collision.asm"
MAPS = [
    TEMP / "maps__CeruleanCave1F.ablk",
    TEMP / "maps__CeruleanCave2F.ablk",
    TEMP / "maps__CeruleanCaveB1F.ablk",
]
CONST_SRC = ROOT / "constants" / "collision_constants.asm"

OUT_PNG = ROOT / "gfx" / "tilesets" / "cerulean_cave.png"
OUT_META = ROOT / "data" / "tilesets" / "cerulean_cave_metatiles.bin"
OUT_PAL = ROOT / "gfx" / "tilesets" / "cerulean_cave_palette_map.asm"
OUT_COLL = ROOT / "data" / "tilesets" / "cerulean_cave_collision.asm"
OUT_BLKS = [
    ROOT / "maps" / "CeruleanCave1F.blk",
    ROOT / "maps" / "CeruleanCave2F.blk",
    ROOT / "maps" / "CeruleanCaveB1F.blk",
]

PAL_NAMES = ["GRAY", "RED", "GREEN", "WATER", "YELLOW", "BROWN", "ROOF", "TEXT"]
NUM_OUT_TILES = 192
VRAM0_TILES = 96
NUM_BLOCKS = 228  # block ids 0..227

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
    "HOLE": "PIT",
    "CAVE_MOUTH_GLOW": "CAVE",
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
    used = {0}
    for path in MAPS:
        used |= set(path.read_bytes())
    used_list = sorted(used)
    if used_list[-1] >= NUM_BLOCKS:
        raise SystemExit(f"map uses block {used_list[-1]}")

    known = pret_collision_names()
    coll_lines = []
    for line in COLL_SRC.read_text(encoding="utf-8").splitlines():
        if "tilecoll" not in line:
            continue
        body = line.split(";", 1)[0].split("tilecoll", 1)[1]
        quads = [REMAP.get(q.strip(), q.strip()) for q in body.split(",")]
        if len(quads) != 4:
            raise SystemExit(f"bad collision line: {line}")
        for name in quads:
            if name not in known:
                raise SystemExit(f"unknown collision {name}")
        coll_lines.append(quads)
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
        blob_tiles.append(flip_tile(extract_tile(im, src), xflip, yflip))
        blob_pals.append(pal)
        return nid

    alloc(0, False, False, 0)
    new_meta = bytearray(NUM_BLOCKS * 16)
    for blk in used_list:
        off = blk * 16
        for i in range(16):
            a = attr[off + i]
            src = meta[off + i] + (128 if a & 0x08 else 0)
            blob_i = alloc(src, bool(a & 0x20), bool(a & 0x40), a & 7)
            new_meta[off + i] = meta_tile_id(blob_i)

    out = Image.new("L", (128, 96), 0)
    for idx, tile in enumerate(blob_tiles):
        x = (idx % 16) * 8
        y = (idx // 16) * 8
        out.paste(as_grayscale(tile), (x, y))
    vals = set(out.getdata())
    if not vals <= {0, 85, 170, 255}:
        raise SystemExit(f"unexpected grayscale values {sorted(vals)}")

    out.save(OUT_PNG)
    OUT_META.write_bytes(new_meta)
    for src, dest in zip(MAPS, OUT_BLKS):
        shutil.copyfile(src, dest)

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

    coll_out = ["; Cerulean Cave collision, baked from Polished's cave tileset."]
    for i, quads in enumerate(coll_lines):
        coll_out.append(f"\ttilecoll {', '.join(quads)} ; {i:02x}")
    OUT_COLL.write_text("\n".join(coll_out) + "\n", encoding="utf-8")

    print(f"tiles used: {len(blob_tiles)} / {NUM_OUT_TILES}")
    print(f"pals: {sorted(set(blob_pals))}")
    print(f"wrote {OUT_PNG}")


if __name__ == "__main__":
    main()
