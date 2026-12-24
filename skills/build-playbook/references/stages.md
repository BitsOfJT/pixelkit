# Stages — detailed checklist

## Phase 0 — Plan the game (no code, no art)

**0.1 Onboarding interview.** Run the `new-game` skill: 5 rounds, one question at a time, ~10 questions total. Write `game-brief.md`. **Gate 1.**

**0.2 Scaffold.** `scripts/create-game <slug>`: game folder, kit submodule pinned to a tag, pack skeleton, chosen style pack, dev scripts, empty benchmark room, `assets.md`.

**0.3 Define the benchmark scene** in pixels and words: camera angle, lighting, palette, one character, two props, ground, one FX. Nothing gets made that is not in this scene.

**0.4 Asset list.** Every asset the benchmark needs: technique (`direct sprite` · `stack` · `tile` · `fx`), native size, directions/poses, priority, where it sits in the scene. Log in `assets.md`. **Gate 2.**

## Phase 1 — Make the art (image model → raw masters)

**1.1 Brief + prompt** for ONE asset (`briefs/ART-###.md`, `prompts/ART-###.md`):
- one playable question the asset answers;
- references attached in exact order, named `@Image1`…`@Image10` in the prompt;
- subject, style words, view/framing;
- **flat keyable background** — pure magenta `#FF00FF`, fallback pale gray or pure green `#00FF00`;
- size/aspect, 2–4 candidates;
- success checklist + canon check.

**1.2 Generate.** The art model is stateless, has no internet, and only sees the prompt + attachments. It outputs flat opaque pictures (no transparency, layers, seeds). One change per edit — re-send the previous result and name the single change. Ask for one isolated subject, clear margins, no shadows/text/labels.

**1.3 Save raw masters untouched.** `raw/<item-id>/<YYYY-MM-DD>/source/candidate-N.png` + `PROMPT.md` (exact prompt, `@Image` order + source paths, model, size, candidate count, SHA-256). Never edit, rename or overwrite raw masters. A new attempt = a new dated folder.

**1.4 Director picks.** Show candidates at full size and at target native resolution. **Gate 3.** If none are good: rewrite prompt and regenerate — never "fix it later in code".

## Phase 2 — Turn art into game assets (build agent, always scripted)

**2.1 Scripted conversion** (`pipeline/`): key the flat background → crop to alpha with margin → Lanczos to target height → quantize to the shared palette (reserved accent colours, no dithering) → binary alpha → bottom-centre pivot → write native 128/256 PNGs + `manifest.json`.
Assertions: binary alpha, exact dimensions, colours within palette. Reproducible from the raw master. **Gate 4.**

**2.2 Stack path (only when technique = `stack`).**
- Get a 4-view sheet (TOP / SIDE / FRONT / BACK, same scale, flat fills, 1px outline) or a 3D/voxel master.
- **4-view gate:** TOP front points down, SIDE front points left; TOP length = SIDE length; TOP width = FRONT/BACK width; SIDE height = FRONT/BACK height; hard edges only; no hidden cavities; object centred.
- Carve: `python3 views_to_slices.py views.png slices.png --slices N --top-nose down --round … --shade … --colours … --preview check.png --html viewer.html`
- Inspect `check.png`: all four extracted views, 8-angle 360° seam sweep, 1:1 delivery tiles, exploded view. Record slice count used. **Gate 5.**

**2.3 Review sheet.** Native size + integer zoom, side-by-side with the reference. Inspect before showing anything. **Gate 6.** Only then does the asset enter `approved/`.

## Phase 3 — Bring it into the game (build agent)

**3.1 Register the asset.** Copy approved files + manifest into the game content folder; add to the asset index; add palette entries only if new.

**3.2 Wire it in.**
- Web runtime: `loadVolume(manifest)` for stacks, sprite loader for direct sprites.
- Godot runtime: `SpriteStack2D.load_manifest()` for stacks, `Sprite2D` for direct sprites.
- Set footprint, aim height, y-sort anchor, shadow, depth layer.

**3.3 Integrate into the benchmark scene** and make it playable: replace placeholder, place it, confirm scale, palette and lighting read.

**3.4 Capture evidence.** Run the game; screenshot the benchmark frame at 1:1 and 3× integer zoom, side-by-side with the reference render. Run the test suite (`npm test`, Godot headless checks); save outputs. **Gate 7.**

## Phase 4 — Review and decide

**4.1 Independent review.** A different agent compares built result to brief + reference render on identity, palette, scale, readability at native size, and unchanged behaviour. Writes `reviews/<item>.md`. **Gate 8.**

**4.2 Director gate. ** Look at the evidence. Outcomes: **approve** (move on) · **one fix** (single scoped change back to the right stage) · **reject** (keep old version, stop that technique). Never loop more than 2–3 attempts on the same method.

**4.3 Expand.** Only after the benchmark scene is approved: repeat one asset at a time. A new mechanic becomes a kit module, not a hack in one game. Always keep the previous verified version.
