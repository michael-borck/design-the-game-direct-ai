#!/usr/bin/env python3
"""Build cover-art.png: a three-by-three wall of frames from the RetroVerse cartridges.

Every tile is a frame from one of our own games, taken from the 2600 hub's
screenshots. No commercial game art is used.

  python3 tools/make_cover_art.py [path/to/retroverse/2600/img]

Then rebuild the cover from book-publisher:
  python3 tools/build_book_cover.py ../design-the-game-direct-ai
"""
import sys
from pathlib import Path
from PIL import Image

BOOK = Path(__file__).resolve().parents[1]
SHOTS = Path(sys.argv[1]) if len(sys.argv) > 1 else BOOK.parents[1] / 'retroverse/2600/img'

# Reading order, left to right, top to bottom. Change a name to change a tile.
TILES = ['long-haul', 'piton', 'b3s23',
         'wake-diver', 'stella-was-alone', 'phosphor-deep',
         'still-life', 'please-go-on', 'spell-caster']
TILE = (600, 400)
GUTTER = 20
INSET = 14  # black border inside each tile, like the edge of a television picture

sheet = Image.new('RGBA', (3 * TILE[0] + 2 * GUTTER, 3 * TILE[1] + 2 * GUTTER), (0, 0, 0, 0))
for i, name in enumerate(TILES):
    tile = Image.new('RGBA', TILE, (0, 0, 0, 255))
    with Image.open(SHOTS / f'{name}.png') as shot:
        shot = shot.convert('RGBA')
    scale = min((TILE[0] - 2 * INSET) / shot.width, (TILE[1] - 2 * INSET) / shot.height)
    shot = shot.resize((round(shot.width * scale), round(shot.height * scale)),
                       Image.Resampling.LANCZOS)
    tile.paste(shot, ((TILE[0] - shot.width) // 2, (TILE[1] - shot.height) // 2))
    sheet.paste(tile, ((i % 3) * (TILE[0] + GUTTER), (i // 3) * (TILE[1] + GUTTER)))
sheet.save(BOOK / 'cover-art.png')
print('cover-art.png', sheet.size)
