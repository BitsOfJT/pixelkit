# Build playbook — idea → art → game-ready → playable → approved

The pipeline for turning an idea into a playable, beautiful 2.5D pixel game on pixelkit.
**Golden rule: image generation makes the art; the build agent turns it into game-ready assets and code; the Director (the user) approves. Nothing skips a stage and nothing skips a gate.**

## Who does what

| Role | Who | Job |
|---|---|---|
| **Director** | The user | Says what the game is, approves art, says "that's the game" |
| **Art model** | Muse Image 2.0 (or any image model) | Produces raw pictures from a brief — stateless, no repo access |
| **Build agent** | OpenCode / Codex / Claude Code | Converts raw pictures into game assets, writes code, integrates, tests, captures evidence |
| **Reviewer** | A second agent, never the builder | Independent check against brief + references before anything is called done |

---

## Phase 0 — Plan the game (no code, no art)

**Step 0.1 — Onboarding interview.** Run the `new-game` skill: 5 rounds, one question at a time, ~10 questions total. Write `game-brief.md` in the game folder.
**Gate 1: Director says "yes, that's the game."**

**Step 0.2 — Scaffold.** `scripts/create-game <slug>`: game folder, kit submodule pinned to a tag, pack skeleton, chosen style pack, dev scripts, empty benchmark room, `assets.md`.

**Step 0.3 — Define the benchmark scene** in pixels and words: camera angle, lighting, palette, one character, two props, ground, one FX. This is the finish line for this whole playbook. Nothing gets made that is not in this scene.

**Step 0.4 — Asset list.** Every asset the benchmark needs, each with: technique (`direct sprite` · `stack` · `tile` · `fx`), native size, directions/poses, priority, and where it sits in the scene. Log in `assets.md`.
**Gate 2: Director approves the asset list.**

---

## Phase 1 — Make the art (image model → raw masters)

**Step 1.1 — Brief + prompt** for ONE asset: `briefs/ART-###.md` and `prompts/ART-###.md`:
- one playable question the asset answers,
- references attached in exact order, named `@Image1`…`@Image10` in the prompt,
- subject, style words, view/framing, **flat keyable background** (pure magenta `#FF00FF`, fallback pale gray or green),
- size/aspect, 2–4 candidates,
- success checklist + canon check.

**Step 1.2 — Generate.** The art model is stateless, has no internet, and only accepts text + attached images. It outputs one flat opaque picture (no transparency, layers, seeds). One change per edit. Ask for one isolated subject, clear margins, no shadows/text/labels.

**Step 1.3 — Save raw masters untouched.** `raw/<item-id>/<YYYY-MM-DD>/source/candidate-N.png` plus `PROMPT.md` (exact prompt, `@Image` order + source paths, model, size, candidate count, SHA-256). Never edit, rename or overwrite raw masters. A new attempt = a new dated folder.

**Step 1.4 — Director picks.** Show candidates at full size and at target native resolution.
**Gate 3: one candidate approved for conversion.** If none are good, rewrite the prompt and regenerate — never "fix it later in code."

---

## Phase 2 — Turn art into game assets (build agent, always scripted)

**Step 2.1 — Scripted conversion** (`pipeline/`): key the flat background → crop to alpha with margin → Lanczos to target height → quantize to the shared palette (reserved accent colours, no dithering) → binary alpha → bottom-centre pivot → write native 128/256 PNGs + `manifest.json`.
Assertions: binary alpha, exact dimensions, colours within palette. Output must be reproducible from the raw master.
**Gate 4: conversion assertions pass.**

**Step 2.2 — Stack path (only when technique = `stack`).**
- Get a 4-view sheet (TOP / SIDE / FRONT / BACK, same scale, flat fills, 1px outline) or a 3D/voxel master.
- **4-view gate:** orientation (TOP front down, SIDE front left), pixel-for-pixel proportions, hard edges only, no hidden cavities, object centred.
- Carve: `python3 views_to_slices.py views.png slices.png --slices N --top-nose down --round … --preview check.png --html viewer.html`
- Inspect `check.png`: all four views, 8-angle sweep, 1:1 delivery tiles, exploded view. Record the slice count actually used.
**Gate 5: 4-view gate + carve check sheet inspected.**

**Step 2.3 — Review sheet.** Native size + integer zoom, side-by-side with the reference. Inspect before showing anything.
**Gate 6: Director visually approves.** Only then does the asset enter `approved/`.

---

## Phase 3 — Bring it into the game (build agent)

**Step 3.1 — Register the asset.** Copy approved files + manifest into the game content folder; add to the asset index; add palette entries only if new.

**Step 3.2 — Wire it in.**
- Web runtime: `loadVolume(manifest)` for stacks, sprite loader for direct sprites.
- Godot runtime: `SpriteStack2D.load_manifest()` for stacks, `Sprite2D` for direct sprites.
- Set footprint, aim height, y-sort anchor, shadow, depth layer.

**Step 3.3 — Integrate into the benchmark scene** and make it playable: replace the placeholder, place it, confirm scale, palette and lighting read.

**Step 3.4 — Capture evidence.** Run the game; screenshot the benchmark frame at 1:1 and 3× integer zoom, side-by-side with the reference render. Run the test suite (`npm test`, Godot headless checks); save outputs.
**Gate 7: build + tests pass, evidence captured.**

---

## Phase 4 — Review and decide

**Step 4.1 — Independent review.** A different agent compares the built result to the brief and reference render: identity, palette, scale, readability at native size, behaviour unchanged. Writes `reviews/<item>.md`.
**Gate 8: independent reviewer signs off.**

**Step 4.2 — Director gate.** Look at the evidence. Three outcomes: **approve** (move on), **one fix** (single scoped change back to the right stage), **reject** (keep the old version, stop that technique). Never loop more than 2–3 attempts on the same method.

**Step 4.3 — Expand.** Only after the benchmark scene is approved: repeat one asset at a time. A new mechanic becomes a kit module, not a hack in one game. Always keep the previous verified version.

---

## Gates (must pass in order)

1. Director approves `game-brief.md`
2. Director approves the asset list
3. Candidate master picked
4. Conversion assertions pass
5. 4-view gate + carve check sheet inspected (stacks only)
6. Director approves the review sheet
7. Build + tests pass, evidence captured
8. Independent reviewer signs off
9. Director approves the benchmark scene

## When something goes wrong

| Symptom | Do this |
|---|---|
| Art doesn't match references | Rewrite prompt / re-roll; don't patch bad art in code |
| 4-view sheet soft or wrong proportions | Regenerate or redraw the sheet — don't "carve harder" |
| Conversion assertion fails | Fix the script; never hand-edit the output |
| Looks good zoomed, mushy at 128 | Fail the review sheet — retune at native size |
| Built frame looks flat vs reference | Compare side-by-side; one lighting/palette fix at a time |
| Kit can't do the mechanic | Write it as a new module + note in the brief; don't fork the runtime |

**Summary:** idea → interview → brief → raw art → scripted conversion/stack → approved asset → integrated scene → evidence → independent review → Director's eye.
