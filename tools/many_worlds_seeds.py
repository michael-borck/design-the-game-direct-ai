"""Is a one-direction win luck or bias? For the Many Worlds case file.

    python3 tools/many_worlds_seeds.py /path/to/many-worlds

Plays always-left and always-right from all 256 starting bytes, beside a coin,
and ten simple patterns from the cartridge's own fixed start. The "before"
figures in the book are from many-worlds commit 507dcd7 (2026-12-15); check
that commit out to get them again. It also runs on build 0.4, with the late
raise at its ordinary setting.
"""
import sys, random
sys.path.insert(0, sys.argv[1] + "/tools")
import deck as D
rnd = random.Random(1)
pats = {"L":"L","R":"R","LR":"LR","RL":"RL","LLR":"LLR","RRL":"RRL","LRR":"LRR","RLL":"RLL","LLRR":"LLRR","RRLL":"RRLL"}
fixed = 0
for i, d in enumerate(D.load_all()[1]):
    def go(f, seed=None):
        r = D.Run(d, i + 1)
        if seed is not None: r.lfsr = seed
        k = 0
        while r.ending is None:
            r.answer(f(k)); k += 1
        return r.ending >= 8
    side = lambda p: (lambda k: "left" if p[k % len(p)] == "L" else "right")
    w = [n for n, p in pats.items() if go(side(p))]
    fixed += len(w)
    pc = lambda f: round(100 * sum(go(f, s) for s in range(256)) / 256)
    coin = round(100 * sum(go(lambda k: rnd.choice(("left", "right")), s) for s in range(256) for _ in range(40)) / 10240)
    print(d["folder"], "left", pc(side("L")), "right", pc(side("R")), "coin", coin, "| fixed-seed pattern wins", w)
print(fixed, "of 60")
