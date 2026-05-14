#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

ok(){ echo "✅ $1"; }
fail(){ echo "❌ $1"; exit 1; }

[ -d .git ] && ok "Git repository detected" || fail "Git repository missing"
[ -f README.md ] && ok "README.md present" || fail "README.md missing"
[ -f PROOF.md ] && ok "PROOF.md present" || fail "PROOF.md missing"
[ -f docs/architecture.md ] && ok "Architecture docs present" || fail "Architecture docs missing"
[ -f docs/mimo-application-answer.md ] && ok "MiMo application answer present" || fail "Application answer missing"
[ -x scripts/health-check.sh ] && ok "Scripts executable" || fail "scripts/health-check.sh not executable"

if git status --short >/tmp/mimo_git_status.txt 2>/dev/null; then
  ok "Git status readable"
fi

mkdir -p out
date -u +"Generated proof timestamp: %Y-%m-%dT%H:%M:%SZ" > out/health-check.txt
ok "Health proof written to out/health-check.txt"

echo
echo "Proof command completed successfully. Screenshot this terminal for MiMo usage evidence."
