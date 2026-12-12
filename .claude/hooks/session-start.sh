#!/usr/bin/env bash
# SessionStart: wstrzykuje aktualny stan repo do kontekstu Claude (stdout trafia do sesji).
cd "${CLAUDE_PROJECT_DIR:-.}" 2>/dev/null || exit 0
out=""
add() { [ -f "$1" ] && out+=$'\n'"### $1"$'\n'"$(head -n 40 "$1")"$'\n'; }
for f in STATUS.md BACKLOG.md NEXT_STEPS.md TODO.md .planning/STATE.md; do add "$f"; done
h=$(ls -t HANDOVER*.md 2>/dev/null | head -n 1); [ -n "$h" ] && add "$h"
log=$(git log --oneline -5 2>/dev/null)
[ -n "$out$log" ] || exit 0
printf '## Stan repo na start sesji\n%s\n### Ostatnie commity\n%s\n' "$out" "$log" | head -n 220
exit 0
