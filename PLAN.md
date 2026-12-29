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
| 28 | Case file for *Many Worlds*, a swipe-card game: the family, the spec against what was built, the four checks counted on six decks, a fixed story that can be learned by heart | New chapter in Part V, "Two Answers, Four Bars" (`26b-`) | Drafted 2026-12-15 |
| 29 | *Many Worlds* as the test case for interesting decisions | Chapter 10, one paragraph | Drafted 2026-12-15 |
| 30 | The player's answers as a seed, and what a fixed game costs | "Dice in the Cartridge", one paragraph and a diagnosis row | Drafted 2026-12-15 |
| 31 | A deck that is the whole game; cards written again for 60 characters | Chapter 17, "Decks of cards" | Drafted 2026-12-15 |
| 32 | Swipe cards genre card | Appendix A (fifteen cards) | Drafted 2026-12-15 |
| 33 | Swipe-card row, RetroVerse line and card line | Appendix H | Done 2026-12-15 |
| 34 | Three diagnosis rows; glossary entries for *flag* and *swipe-card game* | Appendices B and I | Done 2026-12-15 |
| 35 | `tools/many_worlds_counts.py`: plays every run of each deck with the game's own Python rules. The source of the counts in rows 28 to 30 and 32 | `tools/` | Done 2026-12-15 |
| 36 | Michael's own story: the gaps, the 6507 rule, the question behind each game and tool, and what theory is for | New chapter opening Part V, "What I Wanted to Find Out" (`19a-`), one line in the preface | Drafted 2026-12-16 |
| 37 | *Many Worlds* brought up to date (scanline picture, code size), prior-art search recorded, value of information named | "Two Answers, Four Bars", Appendices A and I | Done 2026-12-16 |
| 38 | A second audit corrects the first: one-way wins against luck, the bias seeding would expose, and a player who reads the words | "Two Answers, Four Bars", chapter 10, "Dice in the Cartridge", Appendix A, `tools/many_worlds_seeds.py` | Drafted 2026-12-16 |
| 39 | Build 0.4, before and after: what the fixes did, and how clearer words cancelled the late raise | "Two Answers, Four Bars", "After the audits" | Drafted 2026-12-16 |
| 40 | SwipeVerse credited as the source of *Many Worlds*, with links; the résumé deck as an example of renaming the bars | "Two Answers, Four Bars", chapters 5 and 20, "What I Wanted to Find Out", Appendix A | Drafted 2026-12-16 |
| 41 | The book as a case study of *Conversation, Not Delegation* and *The Human Edge*: where the method held, where it strained, what the games added | New chapter closing Part V, "The Method on Trial" (`27a-`), and the preface | Drafted 2026-12-16 |
| 42 | Opening an arena: doors, a reason to win outside the arena, a rival who exists when the fight is over. *Twenty-Seven Fields* as the worked example, with its first test cartridge put through the test | Chapter 13, new section | Drafted 2026-12-17 |
| 43 | A list of variations is not a world: the "take the fights out" check, run on the nine places | Chapter 13, new section | Drafted 2026-12-17 |
| 44 | Persistence as a follow-up question, "go back and look"; why it is not an eighth pillar, with what each pillar has to keep; a fourth item in the design-walk prompt | Chapters 13 and 14, two new sections | Drafted 2026-12-17 |
| 45 | The everyday meaning of "open world" beside this book's, with sandbox, non-linear and Metroidvania | Chapter 13, new section; Appendices H and I | Drafted 2026-12-17 |
| 46 | Seven diagnosis rows in chapter 13, three of them also in Appendix B with the persistence row that was missing there; open-world and arena duel cards to match | Chapter 13, Appendices A and B | Drafted 2026-12-17 |
| 47 | Case file for the two patches: the smallest change, the original as the test, what would not fit, who was first, a prompt | New chapter in Part V, "Your Own Copy" (`26c-`) | Drafted 2026-12-17 |
| 48 | A patch holds only your own code; how that sits beside "leave the original program alone" | Chapter 2, one paragraph in the genre-or-clone section | Drafted 2026-12-17 |
| 49 | A pointer to the patching chapter for readers who want to change an old game | Chapter 4, one table row | Done 2026-12-17 |
| 50 | *Twenty-Seven Fields* brought up to date: the mender, the bridge, running against fighting | Chapter 13, three places and a diagnosis row | Drafted 2026-12-17 |
| 51 | *Mind the Walls* as the second worked example, from its design and its nine-room test cartridge, without the story's secrets | Chapter 13, new section | Drafted 2026-12-17 |
| 52 | Cartographer refreshed to 2026-12-17: eight commands, ten rooms in one run, `verify`, and the measures that are not to be trusted yet | Chapters 7 and 27, "The Bench", Appendix E with install steps | Done 2026-12-17 |
| 53 | Three diagnosis rows and a glossary entry for *patch* | Appendices B and I | Done 2026-12-17 |
| 54 | Who made the first open world, and why the answers differ: *Elite*, *Ultima*, and *Superman* and *Adventure* on the 2600 | Chapter 13, short section after the definitions | Drafted 2026-12-17 |
| 55 | The arcade *Berzerk*'s map set against the 2600's forgotten rooms; the second player and the new byte count in the *Berzerk* patch | Chapter 13, "Opening an arena"; "Your Own Copy" | Drafted 2026-12-17 |
| 56 | Contradictions found by the audit of 2026-12-17: who has played, what has been checked, the order the books and games were made in, the *E.T.* feet box, *Cloudbase* counted as built, what Cartographer needs to be told, and whether quality rises by itself | Preface, chapters 7, 8, 9, 11, 12, 27, 28, "The Bench", "What I Wanted to Find Out", "The Method on Trial", Afterword, Appendix B | Done 2026-12-17 |
| 57 | The biggest gap, stated up front: nobody but Michael has judged any of the games | Preface, new section "What this version cannot show yet" | Drafted 2026-12-17. Update it when the first outside playtests are in |
| 58 | How to contribute: what would help most, where to send it, how it is credited | New page `contribute.qmd`, before the acknowledgments | Drafted 2026-12-17 |
| 59 | Why *Combat* and *Berzerk* were chosen, in Michael's words; the patches and the open worlds treated as separate things, as the project pages now do; how *Dot & Dash*'s arcade game came about | Chapter 13, "Opening an arena"; "Your Own Copy"; "The Empty Shelf" | Drafted 2026-12-17 |
| 60 | Title Cart: a title for a game it has never seen, the check that never looked at the screen, and what a tool cannot know about a game | "Your Own Copy", new section, a diagnosis row; Appendix E | Drafted 2026-12-17 |
| 61 | What a team used to make and one person can now: Atari's comics and records, a fifth rule (check each extra its own way), hint books and maps, comics and Panelwright, songs (Third Voice, Cartridge Classics) and Switchbox Radio, Hack Kit | "The World Outside the Cartridge" | Drafted 2026-12-18 |
| 62 | More people, more ideas: the craft that is lost and the expression that is gained, a higher average, volume as how new things are found, failing early and often, judgement mattering more; *Binary to Atari* as an example | Preface, new section; "New Filters", "Raising the bar"; "A Studio of One", "Where the time goes" | Drafted 2026-12-20 |
| 63 | Entering a world: the extras serve imaginative immersion (Ermi and Mäyrä), work as a threshold (Genette, Consalvo) and tell one world across media (Jenkins); extras from inside the world and about it; the trailer (Trailerwright); the radio's ads, traffic and town report | "The World Outside the Cartridge"; a pointer in "Design Theory" | Drafted 2026-12-21 |
| 64 | Chapter 29 split in two along the theory: "The World Outside the Cartridge" keeps immersion, the threshold, the five rules and what goes with a cartridge (page, manual, box, maps, hint books, things to hold, the board game); "One World, Many Media" (new, `29a-`) has the transmedia extras (trailer, comics, songs, radio), what players add, and the tools that fed them | Part "The scene" | Done 2026-12-21 |
| 65 | "Putting It Out" (new, `08a-`): a release is a question, making it easy to answer, what each kind of outside feedback can and cannot tell you, from feedback to a brief, and that the verdict belongs to players and time | Part "The loop", after "Play and Diagnose" | Drafted 2026-12-21 |
| 66 | Where to draw the line is personal: no format step is truer to the 2600 than another; the ARM as a screen driver is a feeling, not a rule; what counts is whether the game is good and you can lose yourself in its world; the model is a line of the same shape (more hands, judgement kept) | "The RetroVerse Pattern", "Where you draw your own line" | Done 2026-12-22 |
| 67 | The preface says which parts of the book are theory (checkable), judgement (settled by play) and preference (the author's, with reasons), and points to drawing your own lines | Preface, "What this book can and cannot do" | Done 2026-12-22 |
| 68 | Pushing against the line: *Film to Atari* as the 6507 line used to explore, against MovieCart (step 6); the looks and colour cells (once Mini MovieCart, renamed, MovieCart credited); three limits the model stated as fact; encoding as an artistic choice, so MovieCart files are offered too. A diagnosis row for "the console cannot do it" | "The RetroVerse Pattern", new section after "Where you draw your own line" | Drafted 2026-12-22 |
| 69 | Switchbox, the 1977 room that is the front door to the station, the picture house and the games: channels 4 to 8 in Film to Atari's looks, the test card cartridge, the shelf and blank cartridge, *The Daily Switch* (inside the world) and *Fire Button* (about it). Switchbox Radio updated: on air with songs only, clips wait to be heard | "One World, Many Media", new section before "Tools that fed the world" | Drafted 2026-12-23 |
| 70 | Against the advertising feel: the preface says the book is about creative ways to use AI and spells out copyright; one link per project at most in the text, with a table of the non-game projects in the tools appendix; the Switchbox and Film to Atari sections cut to their lessons | Preface, chapters 19, 27, 29a, appendix e | Done 2026-12-23 |
| 71 | Cartridges for one person: Picture Cart (check it exists first, licence and credit, the anniversary album) and Song to Atari (measure before offering a choice) | "A Studio of One", new section | Drafted 2026-12-23 |
| 72 | *Pick & Mix* (arena duel card) and *Cut & Fill* (management card), one line each | Genre cards | Drafted 2026-12-23 |
| 73 | Why so few shoot-'em-ups: the catalogue is full of them and they are not lesser; the aim was what was missing and worlds to step into; borrowing is named; your goals may differ. The cost of pushing the 6507 (large carts may only play in an emulator). *Stella's Evolution* sketched before AI, longest in development because of the ARM | "What I Wanted to Find Out"; a pointer in the preface | Done 2026-12-23 |
| 74 | *Two Voices*: searching every key for a fit; tune and words each needing to be free; choosing songs for your own cartridge; beside *Pick & Mix* as a party cartridge | Chapters 2, 17 and 29a; appendix h | Drafted 2026-12-26 |
| 75 | A copy to hold: having a cartridge made or building one, format limits, and saying what you allow. "Build Your Own Cartridge", from Michael's guide to the Newbroo Games board, dated and under CC BY-SA 4.0 | "Where the Game Will Be Played", new section; new appendix k; table in appendix e | Drafted 2026-12-26. The AtariAge row needs checking by hand. Update appendix k when Michael has built one |
| 76 | Errors found by the audit of 2026-12-25: the uneven cycle and the depot in game theory, slow movement and lag, three cross-references, Juul introduced, decision logs, the state of *Last Spur*, *Long Haul*, *Pick & Mix* and Third Voice, and the order of two preface paragraphs | Preface, chapters 9, 10, 10b, 11, 13, 14, 19, 20, 29a, 31, appendix a | Done 2026-12-26 |
| 77 | Joining the console to something modern: the picture as a way out (the QR code in the four fortune cartridges), the joystick port as a way in (*Hey Stella*), and four questions that sort a use from a gimmick. *Pick & Mix*'s party card can join once it is built | "One World, Many Media", new section | Drafted 2026-12-26 |
| 78 | Say once what counts as a 2600 now, and take the games as tested (Michael, 2026-12-27). The notes about which machine each game had or had not run on are gone from the case files; facts about unfinished games and outside players stay. Status can drift between ROM, README and landing page, and a separate project is working through that | "The Machine", new section; chapters 7, 16, 18 to 21, 23 to 26, 28 and 31; appendices a and f | Drafted 2026-12-27 |
| 79 | Saving as a way out and back: the password through the picture and the joystick, the SaveKey through the port | Chapters 18 and 29a | Drafted 2026-12-27 |
| 80 | Ways to play and places to find games, shortened from Michael's two lists of 27 December 2026. This changes the decision of 2026-12-07 that the book would not list every way to play | New appendix l | Drafted 2026-12-27 |
| 81 | Title, settings, help and backstory on the cartridge (Michael, 2026-12-28): the old games left these to the manual and the switches; a modern player should reach them with the joystick. A preference, not a rule. Text rises, because falling text is read backwards and costs the same | New chapter, "Before the Game Starts"; pointers in chapters 1, 10 and 17, appendices b and g | Drafted 2026-12-28 |
| 82 | Which QR code to draw, for a designer choosing one: three sizes tested with a phone, what each holds, what each costs, and when to leave it out (Michael, 2026-12-28). The manual code in the fortune cartridges replaces "I have not tried this one yet" | "One World, Many Media", new section; "Before the Game Starts" | Drafted 2026-12-28 |
| 83 | The player's screen: one flickering picture on a tube, a MacBook and a Dell monitor; start steady and offer flicker; small dots against big blocks, at 60% of the width and one colour a row (Michael, 2026-12-28) | "Where the Game Will Be Played", new section; "One World, Many Media"; appendices b, g and i | Drafted 2026-12-28. Michael accepts 30 Hz over the cable or adapter as the cause |
| 84 | The first download with the book: the QR test cartridge and its source in one file, copied from `lot-and-block/qr-test` at `b5d0acf`. It tests a phone and a screen. Copy it again if that one changes (Michael, 2026-12-28) | `downloads/`; "Where the Game Will Be Played" and "One World, Many Media" | Drafted 2026-12-28. Michael's phone read the flickering code from his MacBook the same day |
| 85 | Small cartridges that let a reader compare two choices, with fire to swap. Only where words cannot settle it, with the prompt printed and no long listings. First one: blocks or dots (Michael, 2026-12-28). Ideas after that: feedback on a hit, stiff or smooth movement, colour or shape. They can serve the First Cartridge course too | `downloads/blocks-or-dots`, made by `tools/blocks_or_dots.py`; "Where the Game Will Be Played" | Built 2026-12-28. Michael tried it the same day: "looks good/works well" |
| 86 | Help for players who are stuck: manuals, maps, hints, strategy and walkthroughs keep the game as hard as it was and let each player choose how much help to take. Hidden on purpose is fair, unclear is a fault (Michael, 2026-12-28) | "The World Outside the Cartridge", "Hint books and maps" becomes "A way back in"; one link in "Before the Game Starts" | Drafted 2026-12-29 |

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

- [ ] Rows 28 to 35 were drafted on 2026-12-15 from *Many Worlds*' README and `docs/` at build 0.3. Michael reads each and confirms the numbers. To re-run the counts, check out many-worlds commit 507dcd7 and run `python3 tools/many_worlds_counts.py PATH`.
- [ ] "Two Answers, Four Bars" has no playtest results. Michael has played the cartridge; the chapter needs what he found, above all whether the words tell a player which way a bar will go and whether the flicker tires the eyes.
- [ ] One thing in the chapter is not in the game's own log, and Michael decides it: that the cartridge needs a `PRIOR-ART.md` naming *Reigns*, whose four meters *The Uneasy Crown* shares.
- [ ] Prior art for the swipe-card kind: three web searches on 2026-12-16 found none on the 2600, but AtariAge's forums refused the fetch. Michael to look through the yearly homebrew lists, check *Kingdom Duel*, and ask on the forum. *Reigns* and *Hamurabi* are now checked.
- [ ] *Many Worlds* build 0.4: confirm the figures once it is committed, and decide whether +1 or +2 is the ordinary setting. The chapter's counts section describes build 0.3 (commit 507dcd7) on purpose.
- [ ] "The Method on Trial": Michael agrees, changes or cuts each place where the method is said to strain, above all VET's "Explain" against not reading the assembly. *The Human Edge* chapter 1 uses "vibe coding" for not reading the code, so the two books should agree on the word.
- [ ] "What I Wanted to Find Out" is in Michael's voice and built from one note. He rewrites what is not his, and settles the order of *B3/S23*, the labs and *Please Go On*.
- [ ] The swipe cards card's "Minimum tier" guesses that one deck would fit in 8K. Nobody has tried.

### Open-world gaps, noted and drafted 2026-12-17

Found while asking whether *Combat* could become an open world (project `twenty-seven-fields`). The definition in chapter 13 holds. All four are drafted (rows 42 to 46), from that project's files at commit 6756b0d. What is left:

- [x] Persistence settled by Michael, 2026-12-17: a follow-up question to the three-part test, and not an eighth pillar. See the decisions below.
- [ ] Michael checks the account of his first play of the test cartridge in "Opening an arena", and the everyday definitions of open world, sandbox, non-linear and Metroidvania.
- [x] Check *Berzerk*'s rooms and exits. Done 2026-12-17 from `mind-the-walls/docs/the-original.md`, which found them by running the ROM: four wall plans, nothing remembered.
- [ ] Update "Opening an arena" as *Twenty-Seven Fields* grows. Brought up to the mender's errand on 2026-12-17. The rival still does not roam, the marsh still fails the "take the fights out" check, and the tuning of each field is part way.
- [ ] The four questions in `twenty-seven-fields/first-drive/README.md` (two speeds, whether a fight is worth having, two minutes between bells, the rival's strength) have no answers from play yet. Put them in when they do.
- [ ] *Mind the Walls* has a section drawn from its design document and from what a script found in the nine-room cartridge (row 51). When Michael has played it, add his answers to its four questions. Michael to say whether the section gives away too much of the story.
- [ ] If *Twenty-Seven Fields* is finished, its open world wants a case file in Part V. "Your Own Copy" covers only the arcade patch.

### The patches and Cartographer, 2026-12-17

- [ ] "Your Own Copy" has no play results. Michael adds how the three levels feel in *Combat*, and how *Berzerk* feels with the doors open.
- [ ] Confirm the chapter's figures. They were copied from the two projects' files and not re-run.
- [ ] Title Cart's counts (372 files, 269, 75, 16, 12) are from its README on 2026-12-17, before its two late fixes were tried on the whole collection. Take them again when it has settled.
- [ ] The new paragraph on patches in chapter 2 goes to whoever reads the genre-or-clone section for legal sense.
- [ ] When Cartographer's `measure` is fixed, cut the warning in "The Bench" and chapter 27.
- [ ] Chapter 27 said Cartwright would write Cartographer's description files, quoting a line that is no longer in Cartographer's docs. It is now a paraphrase. Michael confirms the plan or cuts it.
- [ ] "What I Wanted to Find Out" does not mention the two patches. It is in Michael's voice, so he decides whether they belong there.

### From the audit of 2026-12-17

The audit asked if the book lives up to its title, and if it is a case study of *Conversation, Not Delegation* and *The Human Edge*. Its answer: design is delivered; directing, making and telling whether a game is good are each half delivered. It is a good case study of the first book and a partial one of the second. In order of what would help most:

- [ ] **Outside playtests, reported in full.** Two or three people who have never seen the game, one game, the kit in Appendix C, and what changed as a result. *Many Worlds* suits it best, because the simulator has already predicted what players will do. Nothing else does as much for the second half of the subtitle.
- [x] **How to contribute.** Terms settled by Michael, 2026-12-17: playtesters and correctors are named in the acknowledgments if they want to be; the writer of a case file or chapter has their name on it; being an author of the whole book is by invitation. A playtest does not earn authorship, so that it stays independent. In `contribute.qmd`.
- [ ] **One real exchange, printed whole.** The prompt, the reply, what was wrong, the correction. No chapter has one; the prompts are templates and the reply in chapter 14 is invented. Raw session logs exist for *Mind the Walls* and *Twenty-Seven Fields* (`journal-raw/`, kept out of git). They hold account identifiers, so edit before quoting. Chapters 6, 7 or 14 would take it.
- [ ] **One worked build, in rounds.** A new chapter after "Play and Diagnose", with a screenshot for each round. It must not read as a one-shot prompt. Five sentences are the brief, and version 1 is the starting point: small, playable, and shown with its faults. Each round after that is the loop: play it, name what is wrong, ask for one change, check it, play again. Print the prompts that were sent. Include one round where the model was wrong, one where I was, and one change that was undone. Stop where the game did, and say what is still wrong. Make it with a new, small 4K game, so the record is kept from the first message.
- [ ] **Screenshots.** The book has one diagram and no pictures, and much of it is about what is on the screen. Start with the case files.
- [ ] **Revise "The Method on Trial".**
  - *The Human Edge* (chapter 6) puts code you cannot read in the top-right corner of the Trust Tool. This chapter puts the games in the low-stakes corner and does not mention that rule. Answer it.
  - Count what found each fault in the case files: play, simulation, theory, or the model. That tally is the result of the trial.
  - Use The Flock's birds (chapter 26), where the second copy of the rules had the same bug. It limits the claim that checks from outside find what reading would not. The hold nobody bought (chapter 20) limits the claim that a named defect gets fixed.
  - Say what I can do now that I could not before. Both books ask for that and this one leaves it out. No game here was stopped at a gate either; say so, or name one that was.
- [ ] **Who is "I" in "Two Answers, Four Bars"?** "My first reading of this was wrong" is the chapter's best correction, and "The Method on Trial" uses it. A source comment suggests the reading may have been the drafting model's. Only Michael knows. If it was, say so: a second model corrected a first, and a person decided.
- [x] **Slow or quick?** Answered by Michael, 2026-12-17: the books, apps and games were started at different times. Some were quick, some took a long time to polish, some are unfinished, and the ideas in them were slowly collected into the two books. The preface, chapter 30 and "The Method on Trial" now say so.
- [ ] **"Vibe coding" means two things across the books.** See also the item on "The Method on Trial" above. Decide the word once for all three.
- [ ] **Say whether theory found the fault or named it later.** Most case files have a section called "What the theory said was wrong", and in many of them play or measurement found it first. Rename the heading, or mark each one. Chapter 10 needs it most.
- [ ] **Cut.** The book is about 172,000 words. Candidates: the frameworks in chapter 10 that changed no game; "The Empty Shelf", which surveys ten games and follows none; the two unfinished projects in chapter 13, which could move to Part V; the house tooling in chapters 19 and 28; the shared skeleton of the card starters in Appendix A.
- [ ] **"It spends most of its time on one question"** (preface, on open worlds) is not true by length. Part IV is about a sixth of the book. Reword it.
- [ ] **Put sources where readers can see them.** Chapter 31 cites "the research notes" and keeps the authors' names in comments. Appendices H and J say in comments that they were written from memory, and that a listing does not mean I have read the work. Say both in the text.
- [ ] **The awards proposal in chapter 31 asks for this book's own workflow**: a log, a provenance card and the playtest kit. Say so there, and say which of my games would qualify today.
- [ ] **Reported by the audit's readers and not yet checked:** chapter 16 says RAM runs out first and chapter 15 says display time and ROM do; chapter 15 calls E7 the safe choice everywhere and chapter 16 has it unconfirmed on the 2600+; chapter 30 gives a different cause for the end of the awards from chapter 31 and Appendix D; chapter 10 points to chapter 11 for *Adventure*'s one-item limit, and chapter 11 to chapter 10 for twenty-minute sessions, and neither is there.

## Decisions made while drafting

- Subtitle: "Making Atari 2600 Games with AI, and Judging What Comes Back" (Michael, 2026-12-21). The book gives heuristics, checks, playtests and a feedback loop to get a game over the bar; whether it is good is for players and time. The lack of outside verdicts is a limit of the case files, not a hole in the method. The preface section is now "What this book can and cannot do".

- Say once, in the preface, that the games' players have yet to judge them, and that releasing a world for feedback takes some nerve. The case files give their own status in a line and point to the playtest kit, without repeating that only Michael has played (Michael, 2026-12-18: "Are we too hard?"). "The Method on Trial", "A Studio of One" and the playtest chapter keep their fuller account.

- "Hack" and "patch" are both fine (Michael, 2026-12-17, who had first worried that "hack" was loaded). The book says "patch" for our own work and explains "hack" once. The project pages may say "hack".

- Persistence is the ground the seven pillars stand on, and not an eighth pillar (Michael, 2026-12-17). It cannot be asked for alone, and no other pillar can cover for it. Goals, gates, discovery and systems depend on it; readable space and traversal are better for it. The test in chapter 13 keeps its three parts, with "go back and look" as the follow-up.

- Keepers' purpose, in Michael's words of 2026-12-14: it began as a gap in the 2600 catalogue, and six games were a way to look for a simple pattern. Three aims: the player walks to things in place of text menus, decisions are meaningful, and the world shows its state so that not every decision needs a menu. "The Empty Shelf" now opens its account of Keepers with this.

- Other machines (Commodore 64, Apple II, ZX Spectrum, DOS) appear only in Appendix H and in passing in the board-game chapter. The body of the book stays on the 2600, as the README's decision of 2026-12-06 says.
- "Board game" stays as the name of *Collateral*'s fault, but the new chapter says what the fault was: a good board game judged as an open world.
- RetroVerse games are named in the field guide in one plain column, with no description. A row with no RetroVerse game says so.
