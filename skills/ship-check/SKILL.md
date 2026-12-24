---
name: ship-check
description: Use before reporting completion or handing off any pixelkit game or kit change. Run the applicable checks, inspect real rendered evidence at native and zoomed size, compare against the unchanged baseline and reference, and report what is done versus unfinished honestly.
---

# ship-check

1. **Confirm scope and baseline.** Read the game brief, the current task scope and the last verified checkpoint. Confirm no competing writer. Record the baseline before edits (what currently works and what the reference looks like).
2. **Run the applicable checks** and read the complete output and exit code:
   - Web: `npm run typecheck`, `npm run build`, `npm test`, screenshot capture (`npm run shots` or equivalent).
   - Godot: headless test runner (e.g. `python3 -B harness/check.py`, or the game's test runner) — a clean test summary line is required.
   - Art: conversion assertions (binary alpha, dimensions, palette); carve check sheet inspected.
   Preserve blockers. Do not weaken tests to get green.
3. **Inspect real evidence, not just test status.** Screenshot the actual rendered result at 1:1 and integer zoom; compare side-by-side with the unchanged baseline and the style reference at the same camera, scale and speed. A green test suite is not a visual pass.
4. **Independent review** where a second agent is available: reviewer ≠ builder, against the brief and reference.
5. **Classify status honestly** using the strict words: `approved` (Director sign-off) ≠ `verified` (checks pass + evidence inspected) ≠ `reported` (asserted, not reproduced) ≠ `under review` ≠ `not built`.
6. **Hand off a concise note:** changed files, exact commands + observed output, evidence paths, known gaps, what remains untested, next action and intended owner. Keep previous verified versions.
7. **Do not** push, merge, deploy or change remotes without explicit user direction. Do not run repeated generic polish passes — if a method failed 2–3 times, stop and report.
