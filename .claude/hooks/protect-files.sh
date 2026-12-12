#!/usr/bin/env bash
# PreToolUse hook (Edit|Write|MultiEdit): blocks edits to secrets, lockfiles, CI and Terraform state.
# Exit 2 = block, stderr is shown to Claude. Override: edit manually or ask the owner.
input="$(cat)"
file="$(printf '%s' "$input" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*:[[:space:]]*"\(.*\)"$/\1/')"
[ -z "$file" ] && exit 0
base="$(basename "$file")"
case "$base" in
  .env|.env.*)
    case "$base" in .env.example|.env.sample|.env.template) exit 0;; esac
    echo "Zablokowane: $base to plik z sekretami. Edytuj ręcznie." >&2; exit 2;;
  package-lock.json|pnpm-lock.yaml|yarn.lock|bun.lockb|bun.lock|poetry.lock|uv.lock|Cargo.lock|.terraform.lock.hcl)
    echo "Zablokowane: $base to lockfile. Zmieniaj przez package manager, nie ręcznie." >&2; exit 2;;
  *.tfstate|*.tfstate.backup)
    echo "Zablokowane: stan Terraform nie jest edytowany ręcznie." >&2; exit 2;;
esac
case "$file" in
  *.github/workflows/*)
    echo "Zablokowane: CI/CD (.github/workflows) zmieniamy tylko na wyraźną prośbę właściciela." >&2; exit 2;;
esac
exit 0
