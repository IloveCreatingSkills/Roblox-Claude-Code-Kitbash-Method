# Roblox Kitbash Method

**A parts-kit method for Claude Code and Codex, so AI-built Roblox models stop coming out as "box + cylinder".**

Version 0.2 (after internal tests), see [docs/CHANGELOG.md](docs/CHANGELOG.md). A skill that makes your AI build Roblox models (turrets, weapons, vehicles, machines, props) from a reusable parts kit: proportions before detail, one model at a time, and a side-by-side check against your reference.

> Note on file locations: the guides and examples live in `docs/` and `examples/` in this repo. If you only installed a skill folder, the same files are in its `references/` folder (for example `docs/METHOD.md` = `references/METHOD.md`).

## Why AI models come out boxy

Ask an AI for a turret in one go and you usually get a box base and a cylinder barrel. It guesses sizes, never measures them against your reference, then piles on detail to hide a weak shape. More triangles do not help. The fix is a process that decides the shapes first and compares with your reference after each round.

## The method in 5 steps

1. **Read the concept.** Write down silhouette shapes, size ratios, pivots and materials before touching a tool.
2. **Set the scale and a parts kit.** 1 unit = 1 stud, and a kit of named parts with an origin, sockets and a budget.
3. **Block out proportions first.** Big masses only, compared with the reference, before any detail.
4. **Build one model at a time.** Finish, check, report, stop.
5. **Side-by-side check.** Compare with the reference from 3 angles, score 1 to 5, fix anything below 4 (round 0 is the first comparison and is free; then at most 3 fix rounds in total, blockout and detail together), then check connections and budgets.

More in [docs/METHOD.md](docs/METHOD.md) (skill users: `references/METHOD.md`). New to the words? [docs/GLOSSARY.md](docs/GLOSSARY.md) (`references/GLOSSARY.md`). A small made-up walk-through: [examples/worked_example.md](examples/worked_example.md) (`references/worked_example.md`).

## Install

Get the repo first:

```bash
git clone https://github.com/IloveCreatingSkills/Roblox-Claude-Code-Kitbash-Method.git
```

Copy the **whole** skill folder (it includes `references/`) so that `SKILL.md` lands in the right place:

| | Claude Code | Codex |
|---|---|---|
| Copy from | `skills/roblox-kitbash` | `.agents/skills/roblox-kitbash` |
| All projects | `~/.claude/skills/roblox-kitbash/` | `~/.agents/skills/roblox-kitbash/` |
| One project | `<project>/.claude/skills/roblox-kitbash/` | `<project>/.agents/skills/roblox-kitbash/` |

**Claude Code, all projects**

PowerShell (Windows):
```powershell
New-Item -ItemType Directory -Force "$HOME\.claude\skills" | Out-Null
Copy-Item -Recurse Roblox-Claude-Code-Kitbash-Method\skills\roblox-kitbash "$HOME\.claude\skills\"
```
bash (macOS/Linux/Git Bash):
```bash
mkdir -p ~/.claude/skills
cp -r Roblox-Claude-Code-Kitbash-Method/skills/roblox-kitbash ~/.claude/skills/
```

**Codex, all projects**

PowerShell (Windows):
```powershell
New-Item -ItemType Directory -Force "$HOME\.agents\skills" | Out-Null
Copy-Item -Recurse Roblox-Claude-Code-Kitbash-Method\.agents\skills\roblox-kitbash "$HOME\.agents\skills\"
```
bash (macOS/Linux/Git Bash):
```bash
mkdir -p ~/.agents/skills
cp -r Roblox-Claude-Code-Kitbash-Method/.agents/skills/roblox-kitbash ~/.agents/skills/
```

Then restart the agent (or start a new session). Optional: copy [AGENTS.md](AGENTS.md) into your project root for Codex project guidance.

Codex notes: according to the official Codex docs at the time of writing (developers.openai.com/codex/skills), Codex reads `.agents/skills` from the working directory up to the repo root and detects skill changes automatically; I have not tested this on every Codex version or platform. If the skill does not appear, restart Codex and check the current docs.

### How to ask

| Agent | Example request |
|---|---|
| Claude Code | `use the roblox-kitbash skill: build ONE heavy railgun turret in Roblox Studio from this reference image, about 8 studs long` |
| Codex | `$roblox-kitbash build ONE heavy railgun turret in Roblox Studio from this reference image, about 8 studs long` |

More prompts: [examples/model_brief_example.md](examples/model_brief_example.md) (`references/model_brief_example.md`).

## Using it in 4 steps

1. Work in a copy of your place or a new Folder, not your only version. New to Studio? Follow [docs/STUDIO_WALKTHROUGH.md](docs/STUDIO_WALKTHROUGH.md) (`references/STUDIO_WALKTHROUGH.md`).
2. Give the AI your reference image (at least 300 px on its long side) and the size in studs (a character is about 5 studs tall).
3. Approve the concept notes and the kit parts it shows you. It then builds a blockout (big shapes only) and compares front, side and three-quarter views with your reference.
4. Say what is wrong, let it fix (the first comparison is round 0 and is free; then at most 3 fix rounds), then read the report: scores, part count, new kit parts.

For Blender, say so in the request and set one scale for all models (for example 1 Blender unit = 1 stud). Export the mesh yourself and import it into Studio. Nothing is uploaded for you. For headless or script-driven Blender builds (kit parts, sockets, part counts, check-view renders, export) see the section "Blender / script-driven building" in [docs/METHOD.md](docs/METHOD.md) and the check-view script in [docs/STUDIO_WALKTHROUGH.md](docs/STUDIO_WALKTHROUGH.md).

Size classes are starting defaults: small prop, medium, large and character / animal / organic (20 to 60 parts, 1,500 to 5,000 triangles). If your brief gives its own budget, the brief overrides them.

### Which images to give the model

If your AI cannot take screenshots itself, it can only judge what you send. Give it:

- [ ] Reference: **front**, **side** and **top** views (one image with all three is fine)
- [ ] Your result at the **same 3 angles**: front, side, top or three-quarter, with the same zoom
- [ ] The size you want in studs, and the triangle or part budget if you have one
- [ ] A new set of screenshots after every fix round

The AI should say which checks it could not do instead of pretending it compared. An optional script that builds a blockout from a kit table is in [scripts/build_kit_parts.luau](scripts/build_kit_parts.luau) (`references/build_kit_parts.luau`). It is untested: try it in an empty place first and keep a backup. The by-hand steps in the Studio walkthrough are the default path.

## Works with Roblox Studio and Blender

The skill does not connect to anything by itself. It works with Studio or Blender through whatever tools your agent has: an MCP server, scripts it generates for you to run, or screenshots you provide.

## What is in this repo

| Path | Purpose |
|---|---|
| `skills/roblox-kitbash/` | The skill for Claude Code (source of truth), with its own `references/` |
| `.agents/skills/roblox-kitbash/` | The same skill for Codex, with its own `references/` |
| `skills/roblox-kitbash/references/` and `.agents/skills/roblox-kitbash/references/` | Copies of 7 files, kept identical to their sources by `sync_skills.ps1`: `METHOD.md`, `GLOSSARY.md` and `STUDIO_WALKTHROUGH.md` (from `docs/`), `parts_kit_example.json`, `model_brief_example.md` and `worked_example.md` (from `examples/`), `build_kit_parts.luau` (from `scripts/`) |
| `AGENTS.md` | Short project guidance for Codex |
| `docs/` | `METHOD.md`, `GLOSSARY.md`, `STUDIO_WALKTHROUGH.md` (beginner guide for Studio and Blender), `CHANGELOG.md` (version history, repo only) |
| `examples/` | Example parts kit (JSON), example brief, worked example |
| `scripts/` | `sync_skills.ps1` (keeps copies in sync), `build_kit_parts.luau` (optional, untested Studio blockout builder), `make_social_preview.ps1` |
| `CONTRIBUTING.md`, `LICENSE` | How to help; MIT |

To change the skill, edit the Claude copy and the files in `docs/`, `examples/` and `scripts/`, then run `powershell -ExecutionPolicy Bypass -File scripts/sync_skills.ps1` (details in [CONTRIBUTING.md](CONTRIBUTING.md)).

## Honest limits

- There is no measured evidence yet. I have not published a before/after comparison with real screenshots; one is planned (same reference, one model without the skill and one with it). Until then treat the benefit as a design idea, not a proven result.
- It improves the process. It does not guarantee a good model, and quality still depends on your reference and your taste.
- The AI can only compare what it can see. Without screenshots it should ask for them and say which checks it skipped.
- Budgets in the docs are starting points, not Roblox rules. Adjust them for your game.
- Codex paths and behaviour come from the official docs at the time of writing and are not tested here.
- It is not for scripting, UI, terrain or full map layout.

## Example

![Tank example: without vs with the skill](assets/example_tank.png)

Both tanks were built by Claude Haiku at medium effort from the same prompt, one without and one with this skill. Haiku is a small model on purpose, so expect rough results. This is one example, not a benchmark: a larger blind test is still running and its results will be published here when it is done, whatever they show.

The brief asked for a Leopard 2-style tank. The reference photo used in the test is not included here because its licence is unknown. For freely licensed photos of the real vehicle, see [Wikimedia Commons: Leopard 2](https://commons.wikimedia.org/wiki/Category:Leopard_2).

## License

MIT, see [LICENSE](LICENSE). Repo: github.com/IloveCreatingSkills/Roblox-Claude-Code-Kitbash-Method.

Not affiliated with or endorsed by Roblox or Anthropic.
