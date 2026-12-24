# godot/ — Godot 4 runtime (parity)

**Status at v0.0.1: not extracted yet.**

This is where the Godot 4 runtime lands, built after the web reference runtime and the spec are stable.
It reads the same packs as `../web/` and must pass the same conformance packs in `../spec/conformance/`.

Planned parts:
- `SpriteStack2D.gd`-based stack rendering (ply2d Godot 4 adapter is MIT, may be vendored with credit).
- Camera presets, input mapping, save/settings, direct-sprite path.
- A headless test runner that runs the conformance packs.

Do not implement Godot in parallel with early format churn — port after the format survives a real micro-game.
