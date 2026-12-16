"""Counts behind the Many Worlds case file (chapters/26b-two-answers-four-bars.qmd).

    python3 tools/many_worlds_counts.py /path/to/many-worlds

Run it on many-worlds commit 507dcd7 (2026-12-15, build 0.3), which is the
build the chapter's counts describe. Later builds changed tools/sim.py and the
meaning of D.Run's second argument, and this script does not follow them.

It reads the game's decks and plays them with the game's own Python rules
(tools/deck.py and tools/sim.py in the many-worlds repository). It changes
nothing there. Part one counts every run a deck can have, the shape of the
answers, a player who uses only what the screen shows, and how far one changed
answer spreads. Part two counts how often one answer of a card is the safer,
and how early a coin loses. Sampled figures move by a point or two between
runs; the counts of whole runs are exact.
"""
import sys, random
if len(sys.argv) != 2:
    sys.exit(__doc__)
MW = sys.argv[1].rstrip("/")
sys.path.insert(0, MW + "/tools")
import deck as D
import sim as S

# ---- part one

title, decks = D.load_all()[:2]

def clone(r):
    n = D.Run.__new__(D.Run)
    n.d = r.d; n.stats = list(r.stats); n.flags = r.flags; n.seen = set(r.seen)
    n.drawn = r.drawn; n.lfsr = r.lfsr; n.ending = r.ending; n.card = r.card
    return n

def tree(d, page):
    """Every run there is. Returns list of (answers, ending, cards)."""
    out = []
    stack = [(D.Run(d, page), "", [])]
    while stack:
        r, path, cards = stack.pop()
        for side, ch in (("left", "L"), ("right", "R")):
            n = clone(r)
            c2 = cards + [r.card]
            n.answer(side)
            if n.ending is not None:
                out.append((path + ch, n.ending, c2))
            else:
                stack.append((n, path + ch, c2))
    return out

for i, d in enumerate(decks):
    page = i + 1
    name = d["folder"]
    runs = tree(d, page)
    wins = [r for r in runs if r[1] >= 8]
    full = [r for r in runs]
    lens = [len(r[0]) for r in wins]
    seqs = {tuple(r[2]) for r in wins}
    # coin-weighted win share
    cw = sum(2.0 ** -len(r[0]) for r in wins)
    ends = {}
    for r in runs:
        ends[r[1]] = ends.get(r[1], 0) + 1
    print(f"\n== {name}: cards {len(d['cards'])}, runs in all {len(runs)}, good {len(wins)} ({100*len(wins)/len(runs):.1f}% of stories), coin {100*cw:.1f}%")
    print(f"   win run length {min(lens)}-{max(lens)}; distinct card orders among wins {len(seqs)}; endings count {sorted(ends.items())}")
    al = next(r for r in runs if set(r[0]) == {"L"}); ar = next(r for r in runs if set(r[0]) == {"R"})
    print(f"   always left: ends {al[1]} after {len(al[0])}; always right: ends {ar[1]} after {len(ar[0])}")
    # shortest loss
    print(f"   shortest loss: {min(len(r[0]) for r in runs if r[1] < 8)} answers")

    # answers' shapes
    n_ans = up_only = down_only = mixed = 0; moved = 0; mags = []
    for c in d["cards"]:
        for side in ("left", "right"):
            fx = c[side]["fx"]; n_ans += 1
            pos = any(f > 0 for f in fx); neg = any(f < 0 for f in fx)
            up_only += pos and not neg; down_only += neg and not pos; mixed += pos and neg
            moved += sum(1 for f in fx if f); mags += [abs(f) for f in fx if f]
    print(f"   answers {n_ans}: up and down {mixed}, up only {up_only}, down only {down_only}; stats moved avg {moved/n_ans:.2f}; mean size {sum(mags)/len(mags):.2f}, max {max(mags)}")
    flags = sum(1 for c in d["cards"] for s in ("left","right") if c[s]["set"] != D.NO_FLAG)
    need = sum(1 for c in d["cards"] if c["req"] is not None)
    print(f"   answers that set a flag {flags}; cards that need one {need}")

    # careful player's split per card
    rnd = random.Random(2600)
    split = {}
    for n in range(4000):
        r = D.Run(d, page)
        while r.ending is None:
            side = S.careful(d["cards"][r.card], r.stats, rnd)
            s = split.setdefault(r.card, [0, 0]); s[side == "left"] += 1
            r.answer(side)
    onesided = [(d["cards"][c]["id"], l, rr) for c, (rr, l) in split.items() if (l + rr) >= 50 and (l == 0 or rr == 0 or min(l, rr) / (l + rr) < 0.05)]
    print(f"   careful player: cards met {len(split)}; one answer taken 95%+ of the time on {len(onesided)}: {[o[0] for o in onesided]}")

    # players who use only what the screen shows
    def screen(card, stats, rnd):
        # knows which stats move and whether big (>=3) or small; not which way.
        def danger(side):
            t = 0
            for v, f in zip(stats, card[side]["fx"]):
                if f:
                    room = min(v, D.STAT_MAX - v)
                    if room <= 3: t += 10 * (2 if abs(f) >= 3 else 1)
                    elif room <= 6 and abs(f) >= 3: t += 1
            return t
        a, b = danger("left"), danger("right")
        return "left" if a < b or (a == b and rnd.random() < .5) else "right"
    def run_many(who, n=4000):
        w = 0
        for _ in range(n):
            r = D.Run(d, page)
            while r.ending is None:
                r.answer(who(d["cards"][r.card], r.stats, rnd))
            w += r.ending >= 8
        return 100 * w / n
    print(f"   screen-only player (avoids moving a flashing stat, cannot see direction): wins {run_many(screen):.0f}%")

    # how far one changed answer spreads: flip answer k of a coin run, keep the rest
    same = tot = 0; diverged = 0; pairs = 0
    for _ in range(2000):
        seq = [rnd.choice("LR") for _ in range(14)]
        k = rnd.randrange(0, 4)
        seq2 = list(seq); seq2[k] = "L" if seq[k] == "R" else "R"
        def go(sq):
            r = D.Run(d, page); cs = []
            for ch in sq:
                if r.ending is not None: break
                cs.append(r.card); r.answer("left" if ch == "L" else "right")
            return cs, r.ending
        a, ea = go(seq); b, eb = go(seq2)
        ta, tb = a[k+1:], b[k+1:]
        m = min(len(ta), len(tb))
        if m >= 3:
            pairs += 1
            same += sum(1 for x, y in zip(ta, tb) if x == y); tot += m
            diverged += (ta[:m] != tb[:m])
    print(f"   one answer flipped in the first four: later cards in the same place {100*same/max(tot,1):.0f}%; runs whose later cards differ {100*diverged/max(pairs,1):.0f}% of {pairs}")

# ---- part two
print()
rnd = random.Random(2600)
tot_cards = tot_one = 0
for i, d in enumerate(decks):
    page = i + 1
    pick = {}
    for n in range(6000):
        r = D.Run(d, page)
        while r.ending is None:
            c = d["cards"][r.card]
            def risk(side):
                after = [v + f for v, f in zip(r.stats, c[side]["fx"])]
                return sum((v - 10) ** 2 for v in after) + (1000 if any(v <= 0 or v >= 20 for v in after) else 0)
            a, b = risk("left"), risk("right")
            p = pick.setdefault(r.card, [0, 0, 0])
            p[0 if a < b else 1 if b < a else 2] += 1
            r.answer(rnd.choice(("left", "right")))
    one = []
    for cidx, (l, rr, t) in sorted(pick.items()):
        n = l + rr + t
        if n >= 100 and max(l, rr) / n >= 0.9:
            one.append((d["cards"][cidx]["id"], round(100 * max(l, rr) / n)))
    tot_cards += len(pick); tot_one += len(one)
    print(d["folder"], "cards", len(pick), "| safer answer the same 90%+ of visits:", len(one), one)
    # deaths in the first 4 answers for a coin
    early = 0; N = 20000; lens = []
    for n in range(N):
        r = D.Run(d, page); k = 0
        while r.ending is None:
            r.answer(rnd.choice(("left", "right"))); k += 1
        lens.append(k); early += (r.ending < 8 and k <= 5)
    print("   coin: lost within five answers", round(100 * early / N), "% ; median run", sorted(lens)[N // 2])
print(tot_one, "of", tot_cards)
