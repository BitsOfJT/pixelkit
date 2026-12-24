# scripts/ — scaffolding and release helpers

## Install the skills on this machine

```bash
./scripts/install-skills.sh                 # copies skills/ → ~/.agents/skills/
./scripts/install-skills.sh ~/Desktop/my-game   # also into <project>/.agents/skills/
```

Re-run after editing anything under `skills/`.

Planned (not built yet):
- `create-game` — runs the onboarding interview, creates the game folder/repo, adds this repo as a
  submodule pinned to the latest tag, writes the pack skeleton, copies `skills/` into the game,
  prepares the first empty benchmark room.
- `release` — bump version, tag, push; prints the tag for games to pin.

Nothing here may require secrets in a game repo; private access uses the user's Git credentials.
