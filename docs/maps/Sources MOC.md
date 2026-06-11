---
title: Sources MOC
type: moc
tags:
  - moc
---

# Sources MOC

Ingested papers, articles, and learning material.

## All sources (by date)

```dataview
TABLE source_kind, year, authors, status, date
FROM "sources"
WHERE type = "source"
SORT date DESC
```

## By kind

```dataview
TABLE title, year, source_path
FROM "sources"
WHERE type = "source" AND source_kind = "paper"
SORT year DESC
```

## Recent ingest

```dataview
TABLE source_kind, tags, regenerate_cmd AS "Regenerate"
FROM "sources"
WHERE type = "source"
SORT date DESC
LIMIT 15
```
