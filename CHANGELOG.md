# Changelog

## v0.1.1 — 2026-06-17

- **Sources subfolders** — ingest notes under `sources/{kind}/` (`discussions/`, `papers/`,
  `articles/`, `courses/`) instead of flat `sources/`; L0 binaries stay in `sources/raw/`
- New `source_kind: discussion` for Cursor chats and podcast distillates
- [[Sources MOC]] Dataview tables include `folder` column; reference table by kind
- Domain profiles, vault contract, adapter spec, `init-vault.sh`, and obsidian setup updated

## v0.1.0 — 2026-06-11

Initial scaffold:

- Generic vault layout (`runs/`, `sources/`, `concepts/`, `maps/`, `00-system/`)
- Domain profiles: ML experiments, finance sources, literature sources
- Vault adapter spec for project engines
- Adoption guide (`SCAFFOLD.md`) and `init-vault.sh`
- Dataview-ready MOCs and sample run note
- Obsidian setup guide (generic, not HPC-specific)
