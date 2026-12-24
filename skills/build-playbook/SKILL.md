---
name: build-playbook
description: Step-by-step pipeline for turning an idea into a playable 2.5D pixel game on pixelkit — image-generation art, scripted conversion, sprite-stack carving, integration into web/Godot, and review gates. Use when making, converting, integrating or reviewing any game asset or scene.
---

# build-playbook

Golden rule: **image generation makes the art; the build agent turns raw pictures into game-ready assets and code; the Director (the user) approves.** Nothing skips a stage, nothing skips a gate.

Full detail: `references/stages.md` (steps) and `references/gates.md` (gates + failure table). The same content is in `docs/BUILD-PLAYBOOK.md` in the kit repo.

## Phases at a glance

| Phase | Do this | Gate |
|---|---|---|
| **0 — Plan** | Run `new-game` interview → `game-brief.md`; scaffold; define the benchmark scene; write `assets.md` | 1. Director approves brief · 2. Director approves asset list |
| **1 — Art** | One asset per brief + prompt → generate 2–4 candidates → save raw masters untouched + `PROMPT.md` → Director picks | 3. One candidate approved |
| **2 — Game-ready** | Scripted conversion (key, crop, Lanczos, palette, binary alpha, pivot, manifest); stack carving when technique = stack; review sheet | 4. Conversion assertions pass · 5. 4-view gate + carve check sheet (stacks) · 6. Director approves review sheet |
| **3 — Integrate** | Register asset + manifest → wire into runtime → place in benchmark scene → capture evidence (1:1 + 3× zoom + reference) → run tests | 7. Build + tests pass, evidence captured |
| **4 — Review** | Independent reviewer ≠ builder → Director gate: approve / one fix / reject → expand one asset at a time | 8. Reviewer signs off · 9. Director approves benchmark scene |

## Non-negotiables

- One change per art edit; raw masters are never edited, renamed or overwritten (new run = new dated folder).
- Convert, don't upscale. Every native size is derived independently from the raw master by a reproducible script.
- Never claim a flat picture is a stack.
- Do not generate multi-frame walk / attack runs in one shot — animation needs a motion reference and Director's gate.
- Never claim "done" from green tests alone: inspect actual rendered evidence at 1:1 and integer zoom against the unchanged baseline and reference (`ship-check`).
- A failed check blocks the completion claim. Do not weaken checks. Do not loop more than 2–3 attempts on the same method — stop, report, decide.
- Preserve previous verified versions. A new mechanic goes into a reusable kit module, never a fork of the runtime.
