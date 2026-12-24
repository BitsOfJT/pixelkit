---
name: new-game
description: Start any new game idea on pixelkit. Use when the user describes a new game concept, wants to pick a style pack, runtime or tech stack, or asks to scaffold a new game. Runs the onboarding interview and writes game-brief.md before any code or art is made.
---

# new-game — onboarding interview

Your job: turn the game in the user's head into a one-page `game-brief.md` that locks the idea, the look, the technique and the runtime — **before** any code or art is written.

## Hard rules

1. **One question at a time.** Offer 3–4 options with a recommended default; always allow a free-form answer.
2. **Cap ~10 questions across 5 rounds.** If the user says "you pick", pick the default and move on.
3. **Challenge impossible combinations honestly** (see `references/decision-table.md`). Do not promise what the kit cannot do.
4. **Do not scaffold, generate art, or write code until the user explicitly signs off on the brief.**
5. **Write the answers to `game-brief.md`** (template: `assets/game-brief.template.md`). Never rely on chat history.
6. **Say which style pack, modules and runtime you propose** and where each answer came from.

## The five rounds

### Round 1 — The idea (3 questions)
- One sentence: what does the player **do most**? (the core verb)
- What **feeling** should it give? (tense extraction, cozy, frantic arcade, thoughtful, …)
- **References**: games, images, links? (these become the style anchor)

### Round 2 — Loop and scope (3 questions)
- **Win / lose / session**: what does one run look like, how does it end?
- **Scope now**: one-screen toy · small complete game · commercial-scale game?
- **Players**: single-player · local co-op · online? (default: single-player)

### Round 3 — Look (3 questions)
- **Projection**: side view · top-down · 3/4 top-down · isometric 2:1 · free 3D camera
- **Fidelity**: low-res 16-bit · hi-bit · HD-2D (hi-bit sprites in 3D)
- **Palette / style**: pick a style pack or describe it (see `docs/STYLE-GUIDE.md`)

### Round 4 — Stack (2 questions)
- **Runtime**: web/TS · Godot · both? (if both: web is the reference; Godot must pass the conformance packs)
- **Platforms + input**: browser, desktop, mobile; keyboard+mouse / gamepad / touch

### Round 5 — Scope cut (1 question)
- Define the **benchmark scene**: the one frame/situation that must look and feel great first. Everything else is out of scope until it is done.

## Mapping answers → stack

Use `references/decision-table.md`: projection + fidelity → style pack → technique per asset class → modules → runtime. If the idea needs a verb or system no module covers, **say so in the brief** ("needs new module: X — not in kit yet") instead of quietly planning a hack in the runtime.

## Deliverable

Write `game-brief.md` into the new game folder using `assets/game-brief.template.md`, ending with:

> **Approved by <user>, <date>**

Only after that line exists and the user confirmed, move to scaffold (`scripts/create-game`, or manual: submodule + pack skeleton + chosen style pack + copy `skills/` in) and hand off to the `build-playbook` skill.

If the user already has a brief or full design doc: skip the interview, read it, fill `game-brief.md`, and ask the Director to confirm it before building.
