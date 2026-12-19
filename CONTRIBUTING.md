# Contributing

Thanks for helping. Issues and pull requests are welcome, especially reports of where the skill failed on a real model.

## Ground rules

- Keep it generic. No private project names, personal paths, usernames or e-mail addresses in any file.
- Keep both `SKILL.md` files under about 250 lines.
- Add a line to `docs/CHANGELOG.md` for every change that alters the method (it lives in `docs/` only and is not copied into the skills).
- The `Hard rules` and the `Score criteria` table must stay word-for-word identical in `skills/roblox-kitbash/SKILL.md`, `.agents/skills/roblox-kitbash/SKILL.md` and `docs/METHOD.md` (the table). If you change one, change all.
- The Codex copy additionally has a `Tooling notes (Codex)` section. Keep it.
- Do not claim a result you did not check (for example a screenshot or a Codex version you did not run).

## Keeping the two skill copies in sync

The Claude copy (`skills/roblox-kitbash/`) is the source of truth. `docs/`, `examples/` and `scripts/` are the source for the `references/` folders inside both skill folders (`docs/STUDIO_WALKTHROUGH.md` and `scripts/build_kit_parts.luau` are copied there too).

After editing, run from the repo root:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/sync_skills.ps1
```

It refreshes the `references/` folders, mirrors the Claude skill folder into the Codex folder (without overwriting the Codex `SKILL.md`), and reports differences between the two `SKILL.md` files. Use `-DryRun` to only report what would change.

## Issues and pull requests

Please use the issue templates in `.github/ISSUE_TEMPLATE/` (bug report, feature request) and the pull request template. They ask for the agent and version you used (Claude Code or Codex) and for screenshots.

## Pull requests

1. Describe what failed or what you improved, and with which tool (Claude Code, Codex, Studio, Blender).
2. Run the sync script and paste its summary.
3. Keep changes small and focused.

## Roadmap

- Test the optional script `scripts/build_kit_parts.luau` in a clean Roblox Studio place and update its header (it is marked optional and untested until then).
- Add a real before/after screenshot (a model built without the skill next to one built with it) and link it from the README. It will only be added once a real one exists.
- Run more independent tests of the method on different models. The first results are planned to be published here.
- The Codex path (`.agents/skills`, `AGENTS.md`) is untested so far. Reports from Codex users are very welcome.