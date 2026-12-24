# scripts/ — scaffolding and release helpers

**Status at v0.0.1: empty.**

Planned:
- `create-game` — runs the onboarding interview, creates the game folder/repo, adds this repo as a
  submodule pinned to the latest tag, writes the pack skeleton, copies `skills/` into the game,
  prepares the first empty benchmark room.
- `release` — bump version, tag, push; prints the tag for games to pin.

Nothing here may require secrets in a game repo; private access uses the user's Git credentials.
