# Plan: theory, genres, board games and tools

Started 2026-12-14, after an audit of the first draft. The audit found that the book teaches its own method well and gives a thin overview of game theory and of genres. Michael's direction: add all of it. Use the RetroVerse games as examples where they help, keep other examples generic or well known, and do not let the book read as an advertisement.

## What changes

| # | Change | Where | State |
|---|---|---|---|
| 1 | Genre field guide: how genre names work, every main family, a 2600 cartridge and one from another old machine for each, and the 2600's price | New Appendix H | Drafted 2026-12-14 |
| 2 | Glossary: game theory, design theory, genre words, the machine, the method | New Appendix I | Drafted 2026-12-14 |
| 3 | Game theory gaps: Nash equilibrium named, counter cycles, cooperation and betrayal, feedback loops, risk and reward | Chapter 9 | Drafted 2026-12-14 |
| 4 | Design theory gaps: interesting decisions, Caillois's four kinds of play | Chapter 10 | Drafted 2026-12-14 |
| 5 | Board games: a medium with its own genres, what crosses over, what does not, paper prototypes | New chapter in Part III, "What Board Games Know" | Drafted 2026-12-14 |
| 6 | Tools besides the model: assemblers, disassemblers, emulators, Python models, code gates, Cartographer, reading manuals and web pages | New chapter in Part II, "The Bench" | Drafted 2026-12-14 |
| 7 | Cartographer is built (v0.1, 2026-12-13). Chapters 7, 8 and 27 said it was a spec | Chapters 7, 8, 27 | Done 2026-12-14 |
| 8 | Four genre cards for the machine's native kinds: wave shooter, paddle game, platformer, racer | Appendix A | Drafted 2026-12-14 |
| 9 | New rows in the diagnosis table | Appendix B | Done 2026-12-14 |
| 10 | Case file for the strategy-class games: Keepers, Lot & Block, Dot & Dash, Phosphor Deep, with Long Haul, Last Spur and Wake Diver placed by family. It answers "is it a new genre?" | New chapter in Part V, "The Empty Shelf" (`26a-`) | Drafted 2026-12-14 |
| 11 | Management game card | Appendix A (thirteen cards) | Drafted 2026-12-14 |
| 12 | Game feel: frames to answer, weight, the jump, hit boxes, feedback, a feel table for the brief | New chapter in Part III, "The Hand Before the Head" (`10b-`) | Drafted 2026-12-14 |
| 13 | Chance and fairness: the LFSR, seeds, luck before and after a choice, decks, spread, every seed winnable | New chapter in Part III, "Dice in the Cartridge" (`10c-`) | Drafted 2026-12-14 |
| 14 | Reading list, sorted by the chapter that borrows from each work | New Appendix J | Drafted 2026-12-14 |
| 15 | Tuning: ramp shapes, difficulty switches, variations, a target before tuning | New section in chapter 10 | Drafted 2026-12-14 |
| 16 | Two players on one console: five choices, handicap, what the one-player game is | New section in "What Board Games Know" | Drafted 2026-12-14 |
| 17 | Who can play it: colour, flashing, hands, ears, words | New section in chapter 18 | Drafted 2026-12-14 |
| 18 | A genre is free to use, a game is not | New section at the end of chapter 2 | Drafted 2026-12-14 |
| 19 | *Stake & Claim* and *County Seat* as measured examples: a dominant plan, a dominated fort, a cycle that was not real, the first seat, a runaway leader | Chapter 9, with a new section "The first seat" | Drafted 2026-12-15 |
| 20 | The two games with a rival join the case file: the genre table, what was asked, what was built, what the theory said | "The Empty Shelf" | Drafted 2026-12-15 |
| 21 | RetroVerse line and card line under the strategy table | Appendix H | Done 2026-12-15 |
| 22 | Bred players, a league, and how far two runs of the same rules differ | New section in "The Bench" | Drafted 2026-12-15 |
| 23 | A cartridge turned back into a board game, made from the game's own tables | New section in "What Board Games Know" | Drafted 2026-12-15 |
| 24 | Choosing what to build: gaps in the catalogue, a question before a game, an old game as a seed, a name of your own | New section in chapter 5, "Choosing the game" | Drafted 2026-12-15 |
| 25 | `MAKING-OF.md` as a house file, and one game's conversation counted | Chapter 28 and the preface | Drafted 2026-12-15 |
| 26 | Extras brought up to date: the comic, the tabletop sets, the atlas and card, *Cartridge World* | Chapter 29 | Drafted 2026-12-15 |
| 27 | Rival strategy card, from *Stake & Claim* and *County Seat* | Appendix A (fourteen cards) | Drafted 2026-12-15 |

## Still to do

- [ ] Michael reads every new section and sends back what does not say what he means. All of it is a first draft.
- [ ] Clear the new `<!-- CHECK -->` comments. The field guide's examples, years and credits were written from memory and none has been checked against a source.
- [ ] Vet the four new genre cards. No RetroVerse game was started from any of them, and their cost tables are the thinnest part.
- [ ] Decide whether the two new chapters keep their file names (`07a-`, `10a-`) or the chapter files are renumbered. Quarto numbers chapters by order, so the rendered book is already right.
- [ ] Regenerate `rag-documents/` and `llm.txt`. Neither was touched.
- [x] Status refresh, done 2026-12-14 for the four direct statements (chapter 9, two cards, chapter 20) after Michael confirmed Last Spur and Long Haul. Repeat when Long Haul is finished. Original note: The games have moved since the first draft. Chapter 9 and two genre cards still call Last Spur "a spec"; its README of 2026-12-13 reports a 64K cartridge playable from start to finish. Chapter 20 has Long Haul at M2; its README has M0 to M4 built on 64K. Wake Diver is at version 1.0. Michael to confirm each, then one pass through the book.
- [ ] "The Empty Shelf" has no playtest results in it, because there are none yet. Its "What the theory said was wrong" section is predictions. When Keepers playtests come in, replace each prediction with what players did, and add what changed as a result. Keepers is close to stable and waiting on playtesters (Michael, 2026-12-14).
- [ ] A roguelike or turn-based crawl card, from Phosphor Deep and Wake Diver. Not drafted: it needs their decision logs read properly.
- [ ] Michael's fact-check of the CHECK comments, over the next weeks. Appendix H first, since it has the most unverified names and dates.
- [x] Preface: one sentence pointing to the field guide and glossary. Added 2026-12-14.
- [ ] Line edit the new text against `../STYLE.md`.
- [ ] Appendix J was written from memory. Check every author, title and year, and cut any work Michael does not want to stand behind. An entry there does not mean he has read it.
- [ ] The section on genre against clone (end of chapter 2) is not legal advice and says so. Have someone qualified read it, or cut it back to its table.
- [ ] The flash guidance in "Who can play it" (chapter 18) needs a published standard behind it before release.
- [ ] "The Hand Before the Head" has one RetroVerse example, Rail Ghost. Its starting values and byte costs are rules of thumb. Replace them with measurements from a RetroVerse game when one has a feel table.
- [ ] The LFSR listing in "Dice in the Cartridge" has not been assembled. Its period of 255 was checked in Python only.

- [ ] Rows 19 to 27 were drafted on 2026-12-15 from each game's `MAKING-OF.md`, `README.md` and `PRIOR-ART.md` as they stood that day. Michael reads each and confirms the numbers. *County Seat*'s own making-of says small details of its first half may be off.
- [ ] Status refresh for *Dot & Dash* (both versions work), *Lot & Block*, *Stake & Claim* and *County Seat* when each is finished, and for *The Deep Six* when its last games are.
- [ ] The rival strategy card's cost table has no byte counts. Fill it from the two games' builds.

## Decisions made while drafting

- Keepers' purpose, in Michael's words of 2026-12-14: it began as a gap in the 2600 catalogue, and six games were a way to look for a simple pattern. Three aims: the player walks to things in place of text menus, decisions are meaningful, and the world shows its state so that not every decision needs a menu. "The Empty Shelf" now opens its account of Keepers with this.

- Other machines (Commodore 64, Apple II, ZX Spectrum, DOS) appear only in Appendix H and in passing in the board-game chapter. The body of the book stays on the 2600, as the README's decision of 2026-12-06 says.
- "Board game" stays as the name of *Collateral*'s fault, but the new chapter says what the fault was: a good board game judged as an open world.
- RetroVerse games are named in the field guide in one plain column, with no description. A row with no RetroVerse game says so.
