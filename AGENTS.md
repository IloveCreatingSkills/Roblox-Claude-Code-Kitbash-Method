# AGENTS.md (Roblox kitbash guidance)

Copy this file into your Roblox project root, or merge it into your existing AGENTS.md. Codex reads AGENTS.md files from the project root down to the working directory, so keep it short (the default combined size limit is 32 KiB).

## Building Roblox models (turrets, weapons, vehicles, machines, props)

Use this only for models meant for Roblox (built in Roblox Studio, or in Blender for Roblox), not for general 3D modelling.

When asked to build or rebuild a model, use the `roblox-kitbash` skill if it is installed. If it is not installed, follow these rules:

1. Read the reference first. Write down the silhouette shapes, the key size ratios, the pivots and at most 3 materials plus 1 accent before building.
2. Use one scale: 1 unit = 1 stud. Pick a size class and tell the user your part budget before building (small prop 5 to 20 parts, medium 20 to 60, large 60 to 150, character / animal / organic 20 to 60 parts and 1,500 to 5,000 triangles; these are default starting numbers the user may change, and if the user's brief gives its own budget, the brief overrides them; say so in the report).
3. Build from a parts kit (named parts with an origin, sockets and a budget). If a needed part is missing, propose it, show it, and continue only after the user says OK. Exception: if the user said "no questions", add it and list it as new in the report. In Blender a kit part is a named mesh with its origin at its pivot and a `KitPart` custom property, and a socket is an Empty named `socket_<partname>_<n>` parented to the part (see METHOD.md, section "Blender / script-driven building").
4. Block out proportions with big masses only, compare with the reference, and only then add detail.
5. Build ONE model at a time. Stop and report before starting the next one.
6. After each round, compare against the reference from 3 angles. Score silhouette, proportions, key shapes, detail density and materials from 1 to 5 (the criteria for every score are in `.agents/skills/roblox-kitbash/references/METHOD.md`). Fix anything below 4. Round 0 = the first comparison and score (free); each later fix + re-score is one fix round. Maximum 3 fix rounds in total (blockout and detail fix rounds counted together), then report what still fails. If you cannot render or take screenshots, ask the user for reference images and screenshots of your result, write "not checked" for what you could not verify, and never claim a comparison you did not make.
7. No floating parts, stay within the part or triangle budget (report planned versus used), name parts clearly, put pivots where parts move.
8. Never upload, publish or delete anything without the user's explicit yes, and never overwrite an original. Before editing something that exists, back it up (Studio: duplicate the model into ServerStorage as `Backup_<Model>_<date>`; Blender: save a numbered copy such as `name_v002.blend`; plain files: copy to a `_backup` folder). Work in a new file or folder.

Details: see `.agents/skills/roblox-kitbash/references/METHOD.md`.