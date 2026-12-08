#!/usr/bin/env bash
# Prepara uma worktree nova. Fica em scripts/setup-worktree.sh, commitado no repositório.
# O Orca chama este script depois de criar a worktree e entrega:
#   ORCA_ROOT_PATH      pasta principal do projeto (onde estão os .env)
#   ORCA_WORKTREE_PATH  pasta da worktree nova
set -euo pipefail

ROOT="${ORCA_ROOT_PATH:?rode pelo Orca ou defina ORCA_ROOT_PATH}"
WT="${ORCA_WORKTREE_PATH:-$PWD}"
cd "$WT"

# 1. Segredos: copia todo .env* da pasta principal, mantendo subpastas.
#    Ignora dependências e os arquivos de exemplo, que já vêm do git.
( cd "$ROOT" && find . -name '.env*' -type f \
    -not -name '*.example' -not -name '*.sample' \
    -not -path '*/node_modules/*' -not -path '*/.venv/*' -not -path '*/.git/*' ) |
while read -r f; do
  mkdir -p "$(dirname "$f")"
  [ -e "$f" ] || cp "$ROOT/$f" "$f"
  echo "env: $f"
done

# 2. Dependências: detecta pelo lockfile, na raiz e em pastas comuns de monorepo.
install_here() {
  if   [ -f pnpm-lock.yaml ];    then pnpm install --frozen-lockfile
  elif [ -f bun.lockb ] || [ -f bun.lock ]; then bun install --frozen-lockfile
  elif [ -f yarn.lock ];         then yarn install --frozen-lockfile
  elif [ -f package-lock.json ]; then npm ci
  fi
  if   [ -f uv.lock ];           then uv sync
  elif [ -f requirements.txt ];  then python3 -m venv .venv && .venv/bin/pip install -q -r requirements.txt
  fi
}

for dir in . frontend backend web api src apps/* packages/*; do
  [ -d "$dir" ] || continue
  ( cd "$dir" && install_here )
done

# 3. Passos só deste projeto (tipos gerados, migrations locais etc.).
#    Crie scripts/setup-project.sh no repositório se precisar.
if [ -x scripts/setup-project.sh ]; then
  scripts/setup-project.sh
fi

echo "worktree pronta: $WT"
