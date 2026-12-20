<div align="center">

# 🧱 Roblox Kitbash Method

**A parts-kit method for Claude Code and Codex that aims to make AI-built Roblox models look less like "box + cylinder".** 🔧

![License: MIT](https://img.shields.io/badge/license-MIT-green)
![Claude Code](https://img.shields.io/badge/Claude%20Code-supported-D97757)
![Codex](https://img.shields.io/badge/Codex-untested-lightgrey)
![Roblox](https://img.shields.io/badge/Roblox-Studio-E2231A)
![Blender](https://img.shields.io/badge/Blender-optional-F5792A)
![Status: early](https://img.shields.io/badge/status-early-orange)

<p align="center">
  <img src="assets/demo_tank_turntable.gif" alt="Turntable of two tanks: without the skill and with the skill" width="720">
</p>

<sub>Same brief, Claude Haiku at medium effort. One example, not a benchmark.</sub>

</div>

## 📑 Contents

[What is this](#-what-is-this) · [Why](#-why-ai-models-come-out-boxy) · [How it works](#-how-it-works) · [What you get](#-what-you-get) · [Quick start](#-quick-start) · [Example](#-example) · [Status](#-status-and-honesty) · [FAQ](#-faq) · [Contributing](#-contributing) · [License](#-license)

## 🤔 What is this

A skill (version 0.2, see [docs/CHANGELOG.md](docs/CHANGELOG.md)) that makes your AI build Roblox models (turrets, weapons, vehicles, machines, props) from a reusable parts kit: proportions before detail, one model at a time, and a side-by-side check against your reference. It works with Roblox Studio or Blender through whatever tools your agent has: an MCP server, scripts it generates for you to run, or screenshots you provide.

## 📦 Why AI models come out boxy

Ask an AI for a turret in one go and you usually get a box base and a cylinder barrel. It guesses sizes, never measures them against your reference, then piles on detail to hide a weak shape. More triangles do not help. The fix is a process that decides the shapes first and compares with your reference after each round.

## ⚙️ How it works

```mermaid
flowchart LR
    A["Read reference"] --> B["Parts kit"]
    B --> C["Blockout"]
    C --> D["Compare from 3 angles"]
    D --> E["Score 1-5"]
    E -->|"below 4"| F["Fix round (max 3)"]
    F --> D
    E -->|"4 or higher"| G["Report"]
```

1. **Read the concept:** silhouette, size ratios, pivots, materials.
2. **Set the scale and a parts kit:** 1 unit = 1 stud, named parts with an origin, sockets and a budget.
3. **Block out proportions first:** big masses only, compared with the reference.
4. **One model at a time:** finish, check, report, stop.
5. **Side-by-side check:** 3 angles, score 1 to 5, fix anything below 4. Round 0 is the first comparison and is free; then at most 3 fix rounds in total.

More in [docs/METHOD.md](docs/METHOD.md), words explained in [docs/GLOSSARY.md](docs/GLOSSARY.md), a small made-up walk-through in [examples/worked_example.md](examples/worked_example.md). Skill-only installs have the same files in `references/`.

## 🗂️ What you get

| Path | Purpose |
|---|---|
| `skills/roblox-kitbash/` | The skill for Claude Code (source of truth), with its own `references/` |
| `.agents/skills/roblox-kitbash/` | The same skill for Codex |
| `AGENTS.md` | Short project guidance for Codex |
| `docs/` | `METHOD.md`, `GLOSSARY.md`, `STUDIO_WALKTHROUGH.md` (beginner guide for Studio and Blender), `CHANGELOG.md` |
| `examples/` | Example parts kit (JSON), example brief, worked example |
| `scripts/` | `sync_skills.ps1`, optional `build_kit_parts.luau`, `make_social_preview.ps1` |

The `references/` folders inside both skills are copies kept identical by `scripts/sync_skills.ps1` (details in [CONTRIBUTING.md](CONTRIBUTING.md)).

## 🚀 Quick start

Get the repo, then copy the **whole** skill folder (it includes `references/`):

```bash
git clone https://github.com/IloveCreatingSkills/Roblox-Claude-Code-Kitbash-Method.git
```

### 🟠 Claude Code (all projects)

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
For one project only, copy into `<project>/.claude/skills/roblox-kitbash/`. Then restart the agent or start a new session and ask:

```text
use the roblox-kitbash skill: build ONE heavy railgun turret in Roblox Studio from this reference image, about 8 studs long
```

### ⚪ Codex (untested)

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
For one project only, copy into `<project>/.agents/skills/roblox-kitbash/`. Optional: copy [AGENTS.md](AGENTS.md) into your project root. Then restart Codex and ask:

```text
$roblox-kitbash build ONE heavy railgun turret in Roblox Studio from this reference image, about 8 studs long
```

Codex notes: according to the official Codex docs at the time of writing (developers.openai.com/codex/skills), Codex reads `.agents/skills` from the working directory up to the repo root and detects skill changes automatically; I have not tested this on every Codex version or platform. If the skill does not appear, restart Codex and check the current docs.

### 📝 Tips for good results

- Work in a copy of your place or a new Folder, not your only version. New to Studio? See [docs/STUDIO_WALKTHROUGH.md](docs/STUDIO_WALKTHROUGH.md).
- Give a reference image (at least 300 px on its long side) and the size in studs (a character is about 5 studs tall).
- If your AI cannot take screenshots itself, send reference front/side/top views and your result at the same 3 angles after every fix round. It should say which checks it could not do instead of pretending it compared.
- For Blender, say so in the request and set one scale for all models (for example 1 Blender unit = 1 stud). Export and import the mesh yourself; nothing is uploaded for you.
- More prompts: [examples/model_brief_example.md](examples/model_brief_example.md).

## 🖼️ Example

![Tank example: without vs with the skill](assets/example_tank.png)

Both tanks were built by Claude Haiku at medium effort from the same prompt, one without and one with this skill. Haiku is a small model on purpose, so expect rough results. This is one example, not a benchmark: a larger blind test is still running and its results will be published here when it is done, whatever they show.

The brief asked for a Leopard 2-style tank. The reference photo used in the test is not included here because its licence is unknown. For freely licensed photos of the real vehicle, see [Wikimedia Commons: Leopard 2](https://commons.wikimedia.org/wiki/Category:Leopard_2).

## 🔍 Status and honesty

> [!NOTE]
> This is an early version (v0.2). There is no measured evidence yet that the skill is better, so treat the benefit as a design idea, not a proven result. A larger blind test is still running and its results will be published whatever they show. The Codex path is not tested. The optional `scripts/build_kit_parts.luau` is not yet tested in a clean Studio place; the by-hand steps in the Studio walkthrough are the default path. The skill improves the process but does not guarantee a good model. Budgets in the docs are starting points, not Roblox rules. It is not for scripting, UI, terrain or full map layout.

## ❓ FAQ

**Does it connect to Studio or Blender by itself?** No. It uses whatever tools your agent already has (MCP server, generated scripts, screenshots).

**Will it upload or publish my model?** No. The rules say never upload, publish or delete without your explicit yes, and back up before editing anything that exists.

**Is it proven to give better models?** No. See the status box above; the example is one run, not a benchmark.

**Does it work with Codex?** There is a Codex copy in `.agents/skills`, but it has not been tested.

**What does it cost in triangles or parts?** Size classes are starting defaults, for example 20 to 60 parts for a medium model. If your brief gives its own budget, the brief wins.

## 🤝 Contributing

Issues and pull requests are welcome, especially reports of where the skill failed on a real model. See [CONTRIBUTING.md](CONTRIBUTING.md) and the templates in `.github/`.

## 📄 License

MIT, see [LICENSE](LICENSE). Repo: github.com/IloveCreatingSkills/Roblox-Claude-Code-Kitbash-Method.

Not affiliated with or endorsed by Roblox or Anthropic.