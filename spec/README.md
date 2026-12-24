# spec/ — the shared truth

**Status at v0.0.1: empty.**

Planned contents:
- `pack.schema.json` — the game pack format: entities, verbs, stats, items/modifiers, spawn tables, rooms, objectives, camera preset, style ref.
- `conformance/` — test packs with expected outcomes (positions, damage, saves, frame hashes).
- `README.md` — how a pack is structured and how the conformance suite runs.

Both `web/` and `godot/` must pass the same conformance packs on the same pack data.
A feature only becomes "kit" when it is written here first.
