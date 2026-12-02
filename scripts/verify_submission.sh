#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
for item in README.md commands_used.txt LEARNING_NOTES.md screenshots/README.md evidence/EVIDENCE_CHECKLIST.md project_templates/project/docs/.gitkeep project_templates/project/scripts/.gitkeep project_templates/project/bin/.gitkeep project_templates/project/backup/.gitkeep; do
  test -f "$root/$item" && echo "OK $item" || { echo "MISSING $item"; exit 1; }
done
echo "Structure check passed; this does not prove the practical was completed."
