# Changelog

This file lives in `docs/` only. It is not copied into the skill folders.

## Unreleased

- Project logo
- README redesign, tank example image and turntable GIF
- Project title shortened to Kitbash Skill

## v0.2 (after internal tests)

Internal test builds in headless Blender showed three gaps in the skill. Changes:

1. **Blender / script-driven building.** Steps 2, 3 and 6 of `SKILL.md` now say how to work in Blender without a GUI: a kit part is a named mesh object with its origin at its pivot and a `KitPart` custom property; a socket is an Empty named `socket_<partname>_<n>` parented to the part; the kit manifest lists the part types and `parts_used` counts objects with `KitPart` set; parts are placed by moving their origin to the socket's world position; export applies rotation and scale on each mesh first. Detail and bpy snippets are in `METHOD.md` ("Blender / script-driven building"); a headless script that renders front, side and top check views with an orthographic camera is in `STUDIO_WALKTHROUGH.md` (renamed in its title to "Studio and Blender walkthrough"). The snippets were run in a small headless test on Blender 5.3 only.
2. **Size class and triangle budget.** The budget table has a fourth row, "Character / animal / organic" (20 to 60 parts, 1,500 to 5,000 triangles), because a sitting animal model took about 2,000 to 2,600 triangles and 13 to 50 parts, which does not fit the small prop row. New rule: if the user's brief gives its own budget, the brief overrides the table and the report says so. Updated in both `SKILL.md`, `METHOD.md`, `GLOSSARY.md`, `AGENTS.md` and the JSON `budget_table`.
3. **Round definition.** Round 0 = the first comparison and score (free). Each subsequent fix + re-score is one fix round. Max 3 fix rounds. Applied in both `SKILL.md`, `METHOD.md`, `GLOSSARY.md`, `AGENTS.md`, `worked_example.md`, `README.md`, the example brief and the JSON comment.

Also added: a "Version" line in both `SKILL.md` files, this changelog, and a report line saying which budget applied and how many fix rounds were used.

## v0.1 (first version)

First version of the roblox-kitbash skill for Claude Code and Codex: parts kit, proportion blockout before detail, one model at a time, 3-angle side-by-side check scored 1 to 5, max 3 fix rounds, backups before editing, and the supporting files (`METHOD.md`, `GLOSSARY.md`, `STUDIO_WALKTHROUGH.md`, kit template, worked example, example brief, optional untested Luau blockout script, sync script).
