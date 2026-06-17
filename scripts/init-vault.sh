#!/usr/bin/env bash
# Copy wiki-scaffold docs/ into a target project repo.
#
# Usage:
#   ./scripts/init-vault.sh /path/to/your-project
#   ./scripts/init-vault.sh /path/to/your-project --force   # overwrite 00-system and maps only
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SCAFFOLD_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
DOCS_SRC="${SCAFFOLD_ROOT}/docs"

if [[ $# -lt 1 ]]; then
  echo "Usage: $0 /path/to/target-project [--force]" >&2
  exit 1
fi

TARGET="$(cd "$1" && pwd)"
FORCE="${2:-}"
DOCS_DST="${TARGET}/docs"

if [[ ! -d "${DOCS_SRC}" ]]; then
  echo "Error: scaffold docs/ not found at ${DOCS_SRC}" >&2
  exit 1
fi

if [[ -d "${DOCS_DST}" ]]; then
  if [[ "${FORCE}" == "--force" ]]; then
    echo "Merging scaffold into existing ${DOCS_DST} (00-system/, maps/, obsidian_setup.md)..."
    cp -R "${DOCS_SRC}/00-system" "${DOCS_DST}/"
    cp -R "${DOCS_SRC}/maps" "${DOCS_DST}/"
    cp "${DOCS_SRC}/obsidian_setup.md" "${DOCS_DST}/"
    mkdir -p "${DOCS_DST}/runs" "${DOCS_DST}/sources/raw" "${DOCS_DST}/sources/discussions" \
      "${DOCS_DST}/sources/papers" "${DOCS_DST}/sources/articles" "${DOCS_DST}/sources/courses" \
      "${DOCS_DST}/concepts"
  else
    echo "Error: ${DOCS_DST} already exists. Use --force to merge system files, or remove docs/ first." >&2
    exit 1
  fi
else
  echo "Copying vault skeleton to ${DOCS_DST}..."
  cp -R "${DOCS_SRC}" "${DOCS_DST}"
fi

# Ensure auto-gen folders exist
mkdir -p "${DOCS_DST}/runs" "${DOCS_DST}/sources/raw" "${DOCS_DST}/sources/discussions" \
  "${DOCS_DST}/sources/papers" "${DOCS_DST}/sources/articles" "${DOCS_DST}/sources/courses" \
  "${DOCS_DST}/concepts"

# Copy adapter spec to project root if missing
if [[ ! -f "${TARGET}/VAULT-ADAPTER-SPEC.md" ]]; then
  cp "${SCAFFOLD_ROOT}/VAULT-ADAPTER-SPEC.md" "${TARGET}/"
  echo "Copied VAULT-ADAPTER-SPEC.md to project root."
fi

# Copy AGENTS.md example if missing
if [[ ! -f "${TARGET}/AGENTS.md" ]]; then
  cp "${SCAFFOLD_ROOT}/examples/AGENTS.md.example" "${TARGET}/AGENTS.md"
  echo "Copied examples/AGENTS.md.example → AGENTS.md (fill in placeholders)."
fi

echo ""
echo "Done. Next steps:"
echo "  1. Edit ${TARGET}/AGENTS.md"
echo "  2. Open ${DOCS_DST} in Obsidian"
echo "  3. Wire your engine to emit docs/runs/ and docs/sources/{kind}/"
echo "  See ${SCAFFOLD_ROOT}/SCAFFOLD.md"
