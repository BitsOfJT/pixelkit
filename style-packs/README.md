# style-packs/ — the look, locked per game

**Status at v0.0.1: empty.** See `../docs/STYLE-GUIDE.md` for the axes and anatomy.

Planned starter packs:
- `amber-stack/` — 3/4 top-down, hi-bit, direct hi-bit characters, sprite-stack props with visible slice banding; warm amber lit, violet-blue shadow, cyan accents. (Voidfall current target.)
- `clean-hi-bit/` — 3/4 top-down or iso, hi-bit direct sprites and painted grounds, no banding.
- `voxel-diorama/` — free 3D camera, voxel masters, live lighting.
- `lowres-16/` — 320×180, 16-colour, side or top-down, chunky sprites/stacks.
- `hd-2d/` — hi-bit sprites on a 3D stage (high production cost).

Each pack locks: projection · native pixel density · palette + ramps · light direction and shading model ·
outline rule · technique matrix per asset class · banding rule. It also carries the prompt-template
language and slicer defaults for that look.
