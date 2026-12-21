# Design the Game, Direct the AI

*Making Atari 2600 Games with AI, and Judging What Comes Back.*

Status, 2026-12-10: complete first draft. All 31 chapters, preface and seven appendices, about 118,000 words. About 120 `<!-- CHECK -->` comments mark facts to verify before release, most in chapters 9 to 12 and 31, which draw on the AI-drafted research notes. Registered with books-hq and book-publisher (key `game`, web-only). Repository: <https://github.com/michael-borck/design-the-game-direct-ai>.

Update, 2026-12-14: an audit found the overview of game theory and of genres thin. `PLAN.md` has the plan and what is left. Added as first drafts: chapter "The Bench" (Part II, tools besides the model), chapter "What Board Games Know" (Part III), new sections in chapters 9 and 10, four genre cards, Appendix H (a field guide to genres) and Appendix I (a glossary). A third chapter, "The Empty Shelf" (Part V, file `26a-`), is a case file for the management, city-building, courier and roguelike games, and Appendix A gained a management card (thirteen cards). Cartographer's status was brought up to v0.1 in chapters 7, 8, 27 and 28. The new text adds about 50 CHECK comments, and Appendix H was written from memory throughout. The counts in the status line above are now out of date: 34 chapters and nine appendices.

Second update, 2026-12-14: a look for what was still missing found six gaps. Added as first drafts: chapters "The Hand Before the Head" (game feel) and "Dice in the Cartridge" (chance and fairness) in Part III, Appendix J "Further Reading", and four sections: tuning (chapter 10), two players on one console ("What Board Games Know"), who can play it (chapter 18) and genre against clone (chapter 2). The book now has 36 chapters and ten appendices.

Update, 2026-12-15: *Many Worlds* joined the book as a new kind of game, the swipe-card game (a card, two answers, four bars). Added as first drafts: chapter "Two Answers, Four Bars" (Part V, file `26b-`), a swipe cards genre card (Appendix A now has fifteen), and short passages in chapters 10 and 17 and in "Dice in the Cartridge". `tools/many_worlds_counts.py` produces the chapter's counts. `PLAN.md` rows 28 to 35 have the list and what Michael still has to confirm.

Update, 2026-12-17: chapter "Your Own Copy" (Part V, file `26c-`) is a first draft of a case file for two patches, a computer opponent for *Combat* and rooms that stay put and a second player for *Berzerk*. Chapter 13 follows their open-world halves, *Twenty-Seven Fields* and *Mind the Walls*. Cartographer was brought up to date in chapters 7, 27, "The Bench" and Appendix E. `PLAN.md` rows 47 to 55 have the list. Title Cart, which grew out of the two patches, was added the same day (row 60).

Update, 2026-12-17, later: an audit asked if the book lives up to its title. Its contradictions are fixed (`PLAN.md` row 56), the preface now says what this version cannot show, and `contribute.qmd` says how to help and how it is credited. The rest is in `PLAN.md` under "From the audit of 2026-12-17".

## What it is

A web-first book for the Atari 2600 homebrew community about making games by directing an AI model, with game theory and design theory as the language for judging and fixing what the model builds. Open worlds are the focus. The RetroVerse cartridges are the case files. It sits beside *Racing the Beam* and the assembly guides and does not replace them.

## Decided

- Audience: the homebrew community. (Michael, 2026-12-06)
- Written in Quarto, in this repo. `retroverse/atari-game-design/` stays the ideas notebook that feeds it. The atari-lab-kit `KIT.md` and the notebook README point here so the book is found when designing a game. (Michael, 2026-12-06)
- The book does not teach assembly. Chapter 2 points to the Stella Programmer's Guide (Wright), Hugg, Davie, Lampton and *Racing the Beam*. (Michael, 2026-12-06)
- Direction: vibe coding at the centre, theory as the tool for steering it. The spine is the making loop: brief, direct, check, play and diagnose. Every theory chapter ends with a diagnosis table. (Michael, 2026-12-06)
- The book is vibe coding without cognitive surrender (Shaw and Nave's term): the typing is handed over and the thinking is kept. The preface says so in a section of its own, with four lessons: write every decision down, and keep the instructions file short; make the model prove things with pictures and test output; playtest; small, specific briefs. It says the games took hundreds of hours. Chapters 5, 6, 7, 28 and 31 each carry the matching point. (Michael, 2026-12-08; renumbered 2026-12-09)
- Chapter 27, The Workbench, is the last case file in Part V: Cartwright, with Lockstep and Cartographer as its sisters. It is about the ideas and the order of work, and says the screens will have moved on. The centre is Cartwright's dial (Off, Tutor, Suggest, Build) as the way to keep more of the work in the reader's hands. It names batari Basic, DASM, Stella, TIATracker, 8bitworkshop and VCS Game Maker, and says each does its own job better. Chapter 3's Cartwright section was cut to two paragraphs and chapter 4's Route 1 stays the on-ramp, which closes the old open item H. The files for the old chapters 27 to 30 were renamed 28 to 31. (Michael, 2026-12-09)
- The book is agnostic about models. It says "a model" and names a product only where a setup step, a quoted credit or a file name needs one: Appendix E's dated table, the lab kit's credit quoted in chapter 28, and `CLAUDE.md`/`AGENTS.md` in chapter 6. The preface, chapter 4 and Appendix E say that brainstorming, iterating and directing matter more than the model, and that a free or local model will do with smaller steps and more checks. (Michael, 2026-12-09)
- The book is in the first person throughout. Case files say "I" where they said "Michael" or "the author"; quotations from logs, briefs and READMEs keep their own wording, and each case file says once that the Michael in a quotation is me. (Michael, 2026-12-09)
- Appendix A has eight genre cards. The seven added on 2026-12-09 (arena duel, endless runner, maze, single-screen puzzle, conversation game, lab cartridge, 4K series) were drafted from the chapters only, and each carries a CHECK comment listing the lines that are inference. The maze card is the thinnest: the book has no top-down maze of its own. (Michael, 2026-12-09)
- Line edit for AI sentence tics, 2026-12-09: humanizer and unslop to `../STYLE.md`, chiefly verdict tails joined with ", and it is". The preface gained "How this book was made". ASD-STE100 was considered and not used: it suits procedures, not a book with a voice. (Michael, 2026-12-09)
- Be open about AI and lead with design. The last part takes the scene's concerns seriously and argues for new quality filters, drawing on the AI slop research. (Michael, 2026-12-06)
- Title and subtitle settled: "Design the Game, Direct the AI: Making Atari 2600 Games with AI, and Telling Whether They Are Any Good". Game theory proper is one chapter, so it left the subtitle. (Michael, 2026-12-07)
- Subtitle changed to "Making Atari 2600 Games with AI, and Judging What Comes Back". The old one promised a verdict on whether a game is good, which no book can give. (Michael, 2026-12-21)
- Cover: series layout with a wall of nine frames from our own cartridges, built by `tools/make_cover_art.py`. No commercial game art. (2026-12-07)
- Chapter 4, Four Ways In, is the on-ramp: Cartwright and 8bitworkshop for the simplest start, a coding agent with dasm and Stella and then the lab kit for going deeper. Appendix E holds the dated tool list and install steps. The preface now names newcomers as readers. (Michael, 2026-12-07)
- The preface says the RetroVerse games are used because the author owns the rights and knows their faults, not to advertise them, and says why the book stays on the 2600 and not a later machine or engine. (Michael, 2026-12-07)
- Chapter 29, The World Outside the Cartridge, covers the extras around a game. Chapter 28's publishing section points to it. (Michael, 2026-12-07; renumbered 2026-12-09)
- Part IV leans the book toward open worlds with three chapters added on 2026-12-07: 16 A World at Every Size (what fits at 4K, 8K, 16K, 32K and above), 17 Story, Text and Sound (narration, cut scenes, music, speech), 18 Where the Game Will Be Played (consoles, the 2600+, flash cartridges, emulators, controllers, add-ons). Appendix F holds the dated compatibility table, condensed from `retroverse/atari-game-design/report-card-2026-12-06/compatibility.md`. The book does not try to list every way to play a 2600. (Michael, 2026-12-07)
- Cross-references to the series: the preface and chapters 4, 5, 6, 7 and 31 point to *Speak Software*, *Conversation, Not Delegation* and *The Human Edge* where they lean on them. *Conversation, Not Delegation* ("Staying Critical") is the home for the slop and elitism argument; this book, *Speak Software*, *The Human Edge* and *Partner, Don't Police* point to it. (Michael, 2026-12-07)
- Appendix G, Two Checklists, gathers the book into a build checklist (in the order of work) and a quality checklist (for a playable build), with a prompt for having a model audit a repository against them and a one-page version. It says the lists are the book's opinions, that an unticked box is a question, and that ticks are not to be added up. Chapter 5's checklist points to it. (Michael, 2026-12-07)
- Playtest kit in the book. 2600 only, no 7800.
- Atari 2600 focus throughout. Wider ideas (the history of programming, AI slop research, spec- and test-driven development) appear only as a frame, and each one is shown through a 2600 example. (Michael, 2026-12-06)

## Open

- C. Sources: the research `.docx` files in the notebook were drafted with AI help. Check every citation before it goes into a chapter. The AtariAge response (an AI subforum and an "AI Assisted" label) was reported by Tom's Hardware but not yet checked against the forum.
- E. Do not cite the Toner-Rodgers AI materials-discovery study from the slop notes; check its status (it is reported to have been withdrawn).
- F. Chapter 4 and Appendix E name tools and versions as checked in December 2026. Their `<!-- CHECK -->` comments need a pass before release, and the appendix needs re-checking at each release.
- H. Chapter 27 describes Cartwright as of 2026-12-09, from its README, `docs/IDEAS.md` and source. Re-check it and Appendix E against the tool at each release. Lockstep is a draft. Cartographer is public at v0.1 and its passages were refreshed on 2026-12-17; update both when either moves.
- I. Appendix F and chapters 16 and 18 rest on a review that tested nothing on hardware. Re-check at each release, and replace "unconfirmed" cells for the 2600+ when someone has tested.
- G. The cover is not yet recorded in `_cover_mocks/complete-set-v1/manifest.json`, which `check_cover_collection.py` reads.

## Structure

| Part | Chapters |
|---|---|
| I. Why the 2600 | 1 The Machine, 2 Standing on Shoulders, 3 Why the 2600 Suits Directing a Model, 4 Four Ways In |
| II. The loop | 5 The Brief, 6 Directing the Model, 7 Checking the Model's Work, The Bench (file `07a-`), Play and Diagnose |
| III. Theory as diagnosis | Game Theory on the 2600, Design Theory That Fits in 4K, What Board Games Know (file `10a-`), The Hand Before the Head (file `10b-`), Dice in the Cartridge (file `10c-`), Why the Hits Hit, Why the Misses Missed |
| IV. Open worlds | 13 Open Is a Feeling, 14 Seven Pillars and a Gate Graph, 15 The Illusion Toolkit, 16 A World at Every Size, 17 Story, Text and Sound, 18 Where the Game Will Be Played, 19 The RetroVerse Pattern |
| V. Case files | 20 Collateral to Long Haul, 21 Life as an Engine, 22 ELIZA as an Engine, 23 Six Cartridges One Journey, 24 Wake Diver, 25 Stella's Evolution, 26 Worlds That Teach, The Empty Shelf (file `26a-`), Two Answers, Four Bars (file `26b-`), Your Own Copy (file `26c-`), 27 The Workbench |
| VI. The scene | 28 A Studio of One, 29 The World Outside the Cartridge, 30 After the Awards, 31 New Filters for Quality |
| Appendices | A Genre Cards, B Diagnosis Table, C Playtest Kit, D Provenance Card, E Tools and Setup, F Where Each Format Runs, G Two Checklists, H A Field Guide to Genres, I Glossary, J Further Reading |

The numbers in this table are the file names' numbers. Two chapters were added on 2026-12-14 without renumbering the files, so the rendered book's chapter numbers are higher from chapter 8 on.

Each stub lists its draft notes and the files it draws on. Case files share one shape: what I asked for, what the model built, what the theory said was wrong, what I changed.

## Build

```bash
quarto preview
quarto render
```

House style: `../STYLE.md`.
