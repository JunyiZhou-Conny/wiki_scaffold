# Finance sources domain profile

`vault_domain: finance-sources`

Use for learning material, market notes, and reference ingest **before** you have
backtest outputs. When backtests exist, add `finance-backtests` profile or emit `type: run`
notes with finance metrics.

## Output folder

`docs/sources/` for ingested learning material  
`docs/runs/` for backtests and strategy runs (when available)

## Filename convention

- Sources: `2026-06-11-001-campbell-ch21-markets`
- Runs: `2026-06-11-001-momentum-v3`

## Source frontmatter

```yaml
type: source
source_kind: paper              # paper | article | course | book | podcast
source_path: "sources/raw/campbell-ch21.pdf"
authors: ["Campbell", "Lo", "MacKinlay"]
year: 1997
tags:
  - source
  - domain/finance
  - topic/econometrics
```

## Run frontmatter (when backtests exist)

```yaml
type: run
strategy: "momentum-v3"
metrics:
  sharpe: 1.42
  max_drawdown: -0.08
  total_return: 0.23
hyperparameters:
  lookback_days: 20
  rebalance: "weekly"
dataset_hash: "sha256:…"        # price panel snapshot
tags:
  - run
  - domain/finance
  - strategy/momentum
```

## Ingest pipeline

1. Drop PDF/URL reference in `sources/raw/` (gitignore large files if needed)
2. Run `/log-source` skill → structured `sources/*.md`
3. Run `/distill-concepts` → `concepts/*.md` clustered by topic
4. When backtests land, engine emits `runs/*.md` with `parent_id` lineage

## Tag conventions

| Tag prefix | Example |
|---|---|
| `topic/` | `topic/options`, `topic/momentum` |
| `strategy/` | `strategy/mean-reversion` |
| `market/` | `market/equities`, `market/fx` |

## L0 artifacts

- Raw PDFs, exported HTML, course slides under `sources/raw/`
- Backtest output folders, trade logs, config YAML (for runs)
