"""Draw the harbour of downloads/blocks-or-dots.asm twice, and write the cartridge's source.

    python3 tools/blocks_or_dots.py downloads/blocks-or-dots.asm

The scene is drawn once in 40 by 40 blocks, for the playfield, and once in 96
by 80 dots, for the two sprites. Then the pictures go into the program below as
tables, bottom row first, because the program counts its rows down to 0.
"""
import math
import pathlib
import sys

FONT = {  # 3 by 5
    "L": "4 4 4 4 7", "O": "7 5 5 5 7", "W": "5 5 7 7 5", "T": "7 2 2 2 2", "I": "7 2 2 2 7", "D": "6 5 5 5 6",
    "E": "7 4 6 4 7", "0": "7 5 5 5 7", "5": "7 4 7 1 7", "4": "5 5 7 1 1", ":": "0 2 0 2 0", " ": "0 0 0 0 0",
}


def words(g, text, x, y):
    for ch in text:
        for r, bits in enumerate(FONT[ch].split()):
            for c in range(3):
                if int(bits) >> (2 - c) & 1:
                    g[y + r][x + c] = 1
        x += 4


def blocks():
    g = [[0] * 40 for _ in range(40)]
    for y, x0, x1 in ((2, 4, 6), (3, 3, 7), (4, 3, 7), (5, 4, 6)):          # the moon
        g[y][x0:x1 + 1] = [1] * (x1 + 1 - x0)
    for x, y in ((12, 1), (19, 4), (24, 1), (36, 3), (15, 8), (35, 9), (2, 11)):   # stars
        g[y][x] = 1
    g[7][30:32] = [1] * 2                                                   # the lighthouse
    for y in (8, 9):
        g[y][29], g[y][32] = 1, 1
    g[10][28:34] = [1] * 6
    for y in range(11, 22):
        if (y - 11) % 4 != 3:
            g[y][29:33] = [1] * 4
    for y, x in ((22, 27), (23, 25), (24, 24), (25, 22), (26, 21), (27, 20)):      # the cliff
        g[y][x:40] = [1] * (40 - x)
    for y, xs in ((29, (3, 4, 14, 15, 27, 28, 36)), (31, (8, 9, 20, 21, 32, 33))):  # the sea
        for x in xs:
            g[y][x] = 1
    words(g, "LOW TIDE", 4, 34)
    return g


def dots():
    g = [[0] * 96 for _ in range(80)]

    def disc(cx, cy, r, v=1):
        for y in range(80):
            for x in range(96):
                if (x - cx) ** 2 + ((y - cy) * 1.25) ** 2 <= r * r:
                    g[y][x] = v

    def line(x0, y0, x1, y1, v=1, step=1):
        n = max(abs(x1 - x0), abs(y1 - y0), 1)
        for i in range(0, n + 1, step):
            g[round(y0 + (y1 - y0) * i / n)][round(x0 + (x1 - x0) * i / n)] = v

    for x, y in ((30, 3), (45, 8), (52, 2), (60, 5), (88, 6), (37, 16), (4, 27), (91, 20), (26, 24), (84, 12)):
        g[y][x] = 1                                                         # stars
    disc(13, 9, 9)                                                          # the moon, and its craters
    for x, y in ((9, 6), (10, 6), (15, 5), (16, 9), (17, 9), (16, 10), (11, 11), (12, 12), (8, 9), (13, 14)):
        g[y][x] = 0
    for i, (y0, y1) in enumerate(((13, 7), (16, 16), (19, 25))):            # the lamp's beam
        line(66, y0 if i == 1 else 15 + i, 30, y1, step=2)
    line(74, 7, 74, 9)                                                      # the lighthouse: its point, roof and lamp
    for i in range(4):
        g[10 + i][74 - i - 1:74 + i + 2] = [1] * (2 * i + 3)
    for y in range(14, 19):
        g[y][70], g[y][78], g[y][74] = 1, 1, 1
    g[16][72:77] = [1] * 5
    g[19][67:82] = [1] * 15                                                 # the gallery and its rail
    for x in range(67, 82, 2):
        g[18][x] = 1
    g[20][69:80] = [1] * 11
    for y in range(21, 45):                                                 # the tower, in bands
        w = 4 + (y - 21) * 3 / 24
        a, b = round(74 - w), round(74 + w)
        if (y - 21) // 4 % 2:
            g[y][a:b + 1] = [1] * (b + 1 - a)
        else:
            g[y][a] = g[y][b] = 1
    for y in (23, 31, 39):                                                  # its windows
        g[y][74] = 1
    for y in (27, 35):
        g[y][74] = 0
    top = {x: round(45 - 3.5 * math.sin((x - 50) / 46 * math.pi) + max(0, 62 - x) * .7) for x in range(50, 96)}
    for x, t in top.items():                                                # the cliff
        for y in range(max(t, 45 if 64 <= x <= 84 else t), 58):
            g[y][x] = 1 if y <= t + 1 or (x * 3 + y * 5) % 7 < 2 or (y == 57) else 0
    g[41][86:93] = [1] * 7                                                  # the keeper's house
    line(85, 42, 89, 38), line(89, 38, 93, 42)
    for y in range(42, 46):
        g[y][86], g[y][92] = 1, 1
    g[43][88], g[43][90] = 1, 1
    line(24, 34, 24, 53)                                                    # the boat: mast, sails, ropes, hull
    for y in range(36, 51):
        g[y][25 + 1:25 + 1 + round((y - 35) * .8)] = [1] * round((y - 35) * .8)
    line(23, 36, 14, 51), line(14, 51, 22, 51)
    for y in (41, 46):
        for x in range(26, 25 + round((y - 35) * .8)):
            g[y][x] = 0
    for i, y in enumerate(range(53, 58)):
        g[y][10 + i:41 - i] = [1] * (31 - 2 * i)
    for x in (17, 22, 27, 32):
        g[55][x] = 0
    for x, y in ((47, 29), (54, 33)):                                       # gulls
        for dx, dy in ((-3, 0), (-2, -1), (-1, 0), (0, 1), (1, 0), (2, -1), (3, 0)):
            g[y + dy][x + dx] = 1
    for y in range(59, 70):                                                 # the sea, and the moon on it
        for x in range(96):
            if (x + round(2.2 * math.sin(x / 5 + y)) + y * 7) % (9 + (y % 3)) < 3 and y % 2:
                g[y][x] = 1
        if y % 2 == 0:
            w = 2 + (y - 59) // 3
            g[y][13 - w:14 + w] = [1] * (2 * w + 1)
    words(g, "LOW TIDE 05:40", 21, 73)
    return g


def pf(row):
    """40 blocks as the playfield's six bytes: PF0, PF1, PF2, twice."""
    out = []
    for half in (row[:20], row[20:]):
        out += [sum(b << (4 + i) for i, b in enumerate(half[:4])),
                sum(b << (7 - i) for i, b in enumerate(half[4:12])),
                sum(b << i for i, b in enumerate(half[12:]))]
    return out


def table(name, values, binary=False):
    values = values[::-1]
    if binary:
        return [name] + [f"        .byte %{v:08b}" for v in values]
    return [name] + ["        .byte " + ",".join(f"${v:02X}" for v in values[i:i + 10]) for i in range(0, len(values), 10)]


def bands(n, *spec):
    out = []
    for count, colour in spec:
        out += [colour] * count
    assert len(out) == n, len(out)
    return out


def tables():
    b, d, out = blocks(), dots(), []
    rows = [pf(r) for r in b]
    boat = ["...X....", "...XX...", "...XXX..", "...XXXX.", "...XXXXX", "...X....", "XXXXXXXX", ".XXXXXX."]
    gull = ["XX...XX.", "..X.X...", "...X...."]
    bits = lambda s: int(s.replace("X", "1").replace(".", "0"), 2)
    def sprite(rows_, first):               # two shapes to a row of blocks
        t = [0] * 80
        t[first:first + len(rows_)] = map(bits, rows_)
        return t[0::2], t[1::2]
    b0, b1 = sprite(boat, 50)
    g0, g1 = sprite(gull, 24)
    out += ["        align 256", "; The blocks: six bytes of playfield for each of 40 rows"]
    for i in range(6):
        out += table(f"Block{i}", [r[i] for r in rows])
    out += ["        align 256", "; The colour behind the blocks, and of the blocks"]
    out += table("BlockBack", bands(40, (6, 0x90), (6, 0x92), (6, 0x94), (4, 0x66), (3, 0x46), (3, 0x38), (4, 0x94), (8, 0x90)))
    out += table("BlockInk", bands(40, (7, 0x1E), (4, 0x1C), (11, 0x0E), (6, 0xD4), (5, 0x9A), (7, 0x1E)))
    out += ["; The boat and the gull, two shapes to a row"]
    out += table("Boat0", b0) + table("Boat1", b1) + table("Gull0", g0) + table("Gull1", g1)
    for c in range(12):
        if c % 3 == 0:
            out += ["        align 256"]
        if c == 0:
            out += ["; The dots: twelve strips, 8 dots wide and 80 rows tall, left to right"]
        out += table(f"Dots{c}", [sum(v << (7 - i) for i, v in enumerate(r[c * 8:c * 8 + 8])) for r in d], True)
    out += ["        align 256", "; The colour of each row of dots"]
    out += table("DotInk", bands(80, (19, 0x1E), (17, 0x0E), (9, 0x0C), (8, 0xDA), (6, 0x2A), (12, 0x9A), (9, 0x1E)))
    return "\n".join(out)


if __name__ == "__main__":
    here = pathlib.Path(__file__).resolve().parent
    src = (here / "blocks_or_dots.asm.txt").read_text()
    assert src.count("@TABLES@") == 1
    pathlib.Path(sys.argv[1]).write_text(src.replace("@TABLES@", tables()))
