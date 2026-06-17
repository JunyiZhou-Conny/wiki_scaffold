# Adoption guide — graft wiki-scaffold into a project repo

## Overview

Each project repo contains:

1. **`docs/`** — Obsidian vault (copied from this scaffold, then customized)
2. **`AGENTS.md`** — project brain (hard rules, north-star metrics, engine commands)
3. **Engine** — code or skills that emit vault notes per [`VAULT-ADAPTER-SPEC.md`](VAULT-ADAPTER-SPEC.md)

The vault is **per-repo** for clean boundaries. Cross-project knowledge stays siloed unless
you explicitly link across repos in agent sessions.

## Step 1 — Copy the vault skeleton

From this repo:

```bash
# Option A: use the helper script
./scripts/init-vault.sh /path/to/your-project

# Option B: manual copy
cp -R docs/ /path/to/your-project/docs/
```

If the target already has a `docs/` folder, merge carefully:

- Always take scaffold `00-system/` and `maps/` as the base
- Keep project-specific long-form docs (`framework.md`, `hub_usage.md`, …) at `docs/` root
- Map your engine output folder to `runs/` (or symlink — prefer writing directly to `runs/`)

## Step 2 — Add AGENTS.md

Copy [`examples/AGENTS.md.example`](examples/AGENTS.md.example) to the project root and fill in:

| Field | Example |
|---|---|
| Project name + one-liner | speciesOT cross-species OT |
| `vault_domain` | `ml-experiments` |
| L0 locations | results dirs, raw PDFs, backtest output |
| Engine commands | `./hub vault`, `python catalog.py --emit-vault` |
| North-star metric | what "better" means |
| Hard rules | git, env, safety boundaries |

**Precedence:** `AGENTS.md` > engine code > long-form docs > vault notes.

## Step 3 — Wire the engine

Your engine must:

1. Discover L0 artifacts (run dirs, metrics CSVs, PDFs, …)
2. Emit records matching the adapter spec (JSON or markdown)
3. Write to `docs/runs/` and/or `docs/sources/{kind}/` (see adapter spec)
4. Set `regenerate_cmd` in frontmatter so notes are self-describing

**speciesOT reference:** `speciesOT/hub/vault.py` writes to `docs/experiments/` today —
when adopting scaffold v0.1, point output at `docs/runs/` and align frontmatter field names.

## Step 4 — Open Obsidian

1. Install Obsidian v1.12.4+
2. *Open folder as vault* → `<project>/docs/` (not repo root)
3. Install **Dataview** community plugin (or commit plugin manifests from scaffold)
4. Read [`docs/obsidian_setup.md`](docs/obsidian_setup.md)

## Step 5 — Agent skills (recommended)

Add Cursor skills (or Claude Code skills) in the **consumer repo**:

| Skill | Purpose |
|---|---|
| `/regen-vault` | Run engine + validate against adapter spec |
| `/distill-concepts` | Auto-create/update `concepts/` from runs + framework doc |
| `/log-source` | Ingest PDF/URL → `sources/{kind}/` note |
| `/wiki-lint` | YAML validation, orphan detection, broken wikilinks |

Skills live in the consumer repo, not in wiki-scaffold — they call project-specific commands.

## Step 6 — Git hygiene

Add to consumer `.gitignore` (if not already):

```
docs/.obsidian/workspace*.json
docs/.obsidian/graph.json
docs/.obsidian/appearance.json
docs/.obsidian/app.json
docs/.obsidian/hotkeys.json
docs/.obsidian/cache/
```

**Commit once:** `docs/.obsidian/community-plugins.json`, `core-plugins.json`, `plugins/*/`

## Step 7 — Validate

1. Regenerate vault notes from your engine
2. Open `maps/Runs MOC.md` — Dataview table should list runs
3. Open graph view — filter `tag:#run`
4. Ask Cursor: "Why did run X change vs its parent?" — agent should read local vault only

## Upgrading scaffold versions

When wiki-scaffold releases v0.2+:

1. Diff `00-system/` and `maps/` against your project
2. Merge contract/template changes
3. Re-run engine + `/wiki-lint`
4. Check CHANGELOG for breaking schema changes

Do **not** overwrite `runs/`, `sources/`, or `concepts/` from the scaffold — those are project data.
