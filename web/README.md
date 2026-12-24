# web/ — TypeScript + ply2d runtime (reference)

**Status at v0.0.1: not extracted yet.**

This is where the de-Voidfall'd runtime from the private `voidfall-online` repo (`web-proof/`) lands:
the 2.5D presentation kit (pixel framebuffer, integer scaling, stack renderer, camera presets,
Y-sort, FX strips, HUD toolkit, input, save/settings) plus the pack interpreter.

Rules:
- No game-specific numbers or content in this folder — they live in each game's pack.
- First consumer: `games/voidfall-field` (the existing proof must still pass its tests after extraction).
- Extracts only after pack format v0 is defined in `../spec/`.
