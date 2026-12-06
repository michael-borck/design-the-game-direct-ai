# Design the Game, Direct the AI

*Making Atari 2600 Games with Game Theory as the Guide.*

Status, 2026-12-06: complete first draft. All 25 chapters, preface and four appendices, about 86,000 words. About 100 `<!-- CHECK -->` comments mark facts to verify before release, most in chapters 8 to 11 and 25, which draw on the AI-drafted research notes. Registered with books-hq and book-publisher (key `game`, web-only). Repository: <https://github.com/michael-borck/design-the-game-direct-ai>.

## What it is

A web-first book for the Atari 2600 homebrew community about making games by directing an AI model, with game theory and design theory as the language for judging and fixing what the model builds. Open worlds are the focus. The RetroVerse cartridges are the case files. It sits beside *Racing the Beam* and the assembly guides and does not replace them.

## Decided

- Audience: the homebrew community. (Michael, 2026-12-06)
- Written in Quarto, in this repo. `retroverse/atari-game-design/` stays the ideas notebook that feeds it. The atari-lab-kit `KIT.md` and the notebook README point here so the book is found when designing a game. (Michael, 2026-12-06)
- The book does not teach assembly. Chapter 2 points to the Stella Programmer's Guide (Wright), Hugg, Davie, Lampton and *Racing the Beam*. (Michael, 2026-12-06)
- Direction: vibe coding at the centre, theory as the tool for steering it. The spine is the making loop: brief, direct, check, play and diagnose. Every theory chapter ends with a diagnosis table. (Michael, 2026-12-06)
- Be open about AI and lead with design. The last part takes the scene's concerns seriously and argues for new quality filters, drawing on the AI slop research. (Michael, 2026-12-06)
- Playtest kit in the book. 2600 only, no 7800.
- Atari 2600 focus throughout. Wider ideas (the history of programming, AI slop research, spec- and test-driven development) appear only as a frame, and each one is shown through a 2600 example. (Michael, 2026-12-06)

## Open

- A. Title. Working title "Design the Game, Direct the AI", in the series pattern. Earlier working title: "Two Sprites and a Playfield".
- C. Sources: the research `.docx` files in the notebook were drafted with AI help. Check every citation before it goes into a chapter. The AtariAge response (an AI subforum and an "AI Assisted" label) was reported by Tom's Hardware but not yet checked against the forum.
- E. Do not cite the Toner-Rodgers AI materials-discovery study from the slop notes; check its status (it is reported to have been withdrawn).
- D. Cover set (`cover.png`, `cover-art.png`, `cover-design.yml`, `cover-web.jpg`). Registration and repository are done.

## Structure

| Part | Chapters |
|---|---|
| I. Why the 2600 | 1 The Machine, 2 Standing on Shoulders, 3 Why the 2600 Suits Directing a Model |
| II. The loop | 4 The Brief, 5 Directing the Model, 6 Checking the Model's Work, 7 Play and Diagnose |
| III. Theory as diagnosis | 8 Game Theory on the 2600, 9 Design Theory That Fits in 4K, 10 Why the Hits Hit, 11 Why the Misses Missed |
| IV. Open worlds | 12 Open Is a Feeling, 13 Seven Pillars and a Gate Graph, 14 The Illusion Toolkit, 15 The RetroVerse Pattern |
| V. Case files | 16 Collateral to Long Haul, 17 Life as an Engine, 18 ELIZA as an Engine, 19 Six Cartridges One Journey, 20 Wake Diver, 21 Stella's Evolution, 22 Worlds That Teach |
| VI. The scene | 23 A Studio of One, 24 After the Awards, 25 New Filters for Quality |
| Appendices | A Genre Cards, B Diagnosis Table, C Playtest Kit, D Provenance Card |

Each stub lists its draft notes and the files it draws on. Case files share one shape: what I asked for, what the model built, what the theory said was wrong, what I changed.

## Build

```bash
quarto preview
quarto render
```

House style: `../STYLE.md`.
