# Design the Game, Direct the AI

*Making Atari 2600 Games with AI, and Telling Whether They Are Any Good.*

Status, 2026-12-07: complete first draft. All 30 chapters, preface and seven appendices, about 104,000 words. About 110 `<!-- CHECK -->` comments mark facts to verify before release, most in chapters 9 to 12 and 30, which draw on the AI-drafted research notes. Registered with books-hq and book-publisher (key `game`, web-only). Repository: <https://github.com/michael-borck/design-the-game-direct-ai>.

## What it is

A web-first book for the Atari 2600 homebrew community about making games by directing an AI model, with game theory and design theory as the language for judging and fixing what the model builds. Open worlds are the focus. The RetroVerse cartridges are the case files. It sits beside *Racing the Beam* and the assembly guides and does not replace them.

## Decided

- Audience: the homebrew community. (Michael, 2026-12-06)
- Written in Quarto, in this repo. `retroverse/atari-game-design/` stays the ideas notebook that feeds it. The atari-lab-kit `KIT.md` and the notebook README point here so the book is found when designing a game. (Michael, 2026-12-06)
- The book does not teach assembly. Chapter 2 points to the Stella Programmer's Guide (Wright), Hugg, Davie, Lampton and *Racing the Beam*. (Michael, 2026-12-06)
- Direction: vibe coding at the centre, theory as the tool for steering it. The spine is the making loop: brief, direct, check, play and diagnose. Every theory chapter ends with a diagnosis table. (Michael, 2026-12-06)
- Be open about AI and lead with design. The last part takes the scene's concerns seriously and argues for new quality filters, drawing on the AI slop research. (Michael, 2026-12-06)
- Title and subtitle settled: "Design the Game, Direct the AI: Making Atari 2600 Games with AI, and Telling Whether They Are Any Good". Game theory proper is one chapter, so it left the subtitle. (Michael, 2026-12-07)
- Cover: series layout with a wall of nine frames from our own cartridges, built by `tools/make_cover_art.py`. No commercial game art. (2026-12-07)
- Chapter 4, Four Ways In, is the on-ramp: Cartwright and 8bitworkshop for the simplest start, a coding agent with dasm and Stella and then the lab kit for going deeper. Appendix E holds the dated tool list and install steps. The preface now names newcomers as readers. (Michael, 2026-12-07)
- The preface says the RetroVerse games are used because the author owns the rights and knows their faults, not to advertise them, and says why the book stays on the 2600 and not a later machine or engine. (Michael, 2026-12-07)
- Chapter 28, The World Outside the Cartridge, covers the extras around a game. Chapter 27's publishing section points to it. (Michael, 2026-12-07)
- Part IV leans the book toward open worlds with three chapters added on 2026-12-07: 16 A World at Every Size (what fits at 4K, 8K, 16K, 32K and above), 17 Story, Text and Sound (narration, cut scenes, music, speech), 18 Where the Game Will Be Played (consoles, the 2600+, flash cartridges, emulators, controllers, add-ons). Appendix F holds the dated compatibility table, condensed from `retroverse/atari-game-design/report-card-2026-12-06/compatibility.md`. The book does not try to list every way to play a 2600. (Michael, 2026-12-07)
- Cross-references to the series: the preface and chapters 4, 5, 6, 7 and 30 point to *Speak Software*, *Conversation, Not Delegation* and *The Human Edge* where they lean on them. *Conversation, Not Delegation* ("Staying Critical") is the home for the slop and elitism argument; this book, *Speak Software*, *The Human Edge* and *Partner, Don't Police* point to it. (Michael, 2026-12-07)
- Appendix G, Two Checklists, gathers the book into a build checklist (in the order of work) and a quality checklist (for a playable build), with a prompt for having a model audit a repository against them and a one-page version. It says the lists are the book's opinions, that an unticked box is a question, and that ticks are not to be added up. Chapter 5's checklist points to it. (Michael, 2026-12-07)
- Playtest kit in the book. 2600 only, no 7800.
- Atari 2600 focus throughout. Wider ideas (the history of programming, AI slop research, spec- and test-driven development) appear only as a frame, and each one is shown through a 2600 example. (Michael, 2026-12-06)

## Open

- C. Sources: the research `.docx` files in the notebook were drafted with AI help. Check every citation before it goes into a chapter. The AtariAge response (an AI subforum and an "AI Assisted" label) was reported by Tom's Hardware but not yet checked against the forum.
- E. Do not cite the Toner-Rodgers AI materials-discovery study from the slop notes; check its status (it is reported to have been withdrawn).
- F. Chapter 4 and Appendix E name tools and versions as checked in December 2026. Their `<!-- CHECK -->` comments need a pass before release, and the appendix needs re-checking at each release.
- H. Chapter 3's section "A route with no code and no AI" overlaps chapter 4's Cartwright route. Decide which keeps the detail.
- I. Appendix F and chapters 16 and 18 rest on a review that tested nothing on hardware. Re-check at each release, and replace "unconfirmed" cells for the 2600+ when someone has tested.
- G. The cover is not yet recorded in `_cover_mocks/complete-set-v1/manifest.json`, which `check_cover_collection.py` reads.

## Structure

| Part | Chapters |
|---|---|
| I. Why the 2600 | 1 The Machine, 2 Standing on Shoulders, 3 Why the 2600 Suits Directing a Model, 4 Four Ways In |
| II. The loop | 5 The Brief, 6 Directing the Model, 7 Checking the Model's Work, 8 Play and Diagnose |
| III. Theory as diagnosis | 9 Game Theory on the 2600, 10 Design Theory That Fits in 4K, 11 Why the Hits Hit, 12 Why the Misses Missed |
| IV. Open worlds | 13 Open Is a Feeling, 14 Seven Pillars and a Gate Graph, 15 The Illusion Toolkit, 16 A World at Every Size, 17 Story, Text and Sound, 18 Where the Game Will Be Played, 19 The RetroVerse Pattern |
| V. Case files | 20 Collateral to Long Haul, 21 Life as an Engine, 22 ELIZA as an Engine, 23 Six Cartridges One Journey, 24 Wake Diver, 25 Stella's Evolution, 26 Worlds That Teach |
| VI. The scene | 27 A Studio of One, 28 The World Outside the Cartridge, 29 After the Awards, 30 New Filters for Quality |
| Appendices | A Genre Cards, B Diagnosis Table, C Playtest Kit, D Provenance Card, E Tools and Setup, F Where Each Format Runs, G Two Checklists |

Each stub lists its draft notes and the files it draws on. Case files share one shape: what I asked for, what the model built, what the theory said was wrong, what I changed.

## Build

```bash
quarto preview
quarto render
```

House style: `../STYLE.md`.
