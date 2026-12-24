# Gates and failure handling

## Gates (must pass in order)

| # | Gate | Passed when |
|---|---|---|
| 1 | Brief | Director says "yes, that's the game" on `game-brief.md` |
| 2 | Asset list | Director approves the benchmark's asset list |
| 3 | Art pick | One candidate master chosen by the Director |
| 4 | Conversion | Script assertions pass: binary alpha, exact dimensions, palette-compliant |
| 5 | Stack carve | 4-view gate passed + `check.png` inspected (all views, 8-angle sweep, 1:1 tiles, exploded) |
| 6 | Review sheet | Director visually approves native + zoomed art against references |
| 7 | Integration | Build + tests pass, evidence captured (1:1 + 3× zoom + reference side-by-side) |
| 8 | Independent review | Reviewer ≠ builder signs off in `reviews/<item>.md` |
| 9 | Benchmark scene | Director approves the finished benchmark scene |

## When something goes wrong

| Symptom | Do this |
|---|---|
| Art doesn't match references | Rewrite prompt / re-roll; don't patch bad art in code |
| 4-view sheet soft or wrong proportions | Regenerate or redraw the sheet — don't "carve harder" |
| Conversion assertion fails | Fix the script; never hand-edit the output |
| Looks good zoomed, mushy at 128 | Fail the review sheet — retune at native size |
| Built frame looks flat vs reference | Compare side-by-side; one lighting/palette fix at a time |
| Kit can't do the mechanic | Write it as a new module + note in the brief; don't fork the runtime |
| Same method failed 2–3 times | Stop. Report what failed honestly, preserve the old version, ask the Director |

## Status words (never collapse them)

- **approved** — Director's visual sign-off
- **verified** — automated checks pass and the evidence was inspected
- **reported** — asserted, not reproduced
- **under review** — awaiting independent check
- **not built** — still a plan
