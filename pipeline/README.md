# pipeline/ — art scripts and prompt templates

**Status at v0.0.1: not extracted yet.** Working scripts and plans currently live in the private
`voidfall-online` repo (`art/scripts/`, `art/briefs/`, `art/prompts/`, `Dots/.../scripts/views_to_slices.py`).

Planned contents:
- `key_background.py` — flat background → alpha (magenta / pale gray / green).
- `convert_sprite.py` — raw master → native 128/256 PNG + manifest (Lanczos, palette, binary alpha, pivot).
- `palette.py` — shared palette with reserved accents.
- `review_sheet.py` — native + integer zoom + side-by-side reference sheet.
- `carve.py` / vendored `views_to_slices.py` — 4-view visual hull → slice strip + check sheet.
- `prompt-templates/` — mirrors the `art-pipeline` skill references.

Every script must be idempotent and reproducible from the raw master; assertions fail the build on
wrong alpha, dimensions or palette.
