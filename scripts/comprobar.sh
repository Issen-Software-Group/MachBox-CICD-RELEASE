#!/usr/bin/env bash
# Este repositorio es público: solo admite documentación y estos scripts.
set -euo pipefail
cd "$(dirname "$0")/.."
MAL=0
while IFS= read -r f; do
  case "$f" in
    README.md|AGENTS.md|CLAUDE.md|GEMINI.md|.gitignore|.gitattributes|SECURITY.md|.github/CODEOWNERS|.github/ISSUE_TEMPLATE/*.yml|.github/assets/*.svg|.github/assets/*.jpg|docs/*.md|scripts/*.sh|scripts/manifiesto.py) ;;
    *) echo "No permitido: $f"; MAL=1 ;;
  esac
done < <(git ls-files --cached --others --exclude-standard)
if git grep -nIE -e '-----BEGIN [A-Z ]*PRIVATE KEY|otpauth://|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_' -- ':!scripts/comprobar.sh'; then
  echo "Parece haber un secreto"; MAL=1
fi
if [ "$MAL" -eq 0 ]; then echo "Correcto"; else exit 1; fi
