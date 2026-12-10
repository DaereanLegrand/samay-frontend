#!/usr/bin/env bash
# =============================================================================
# check_no_contributor_traces.sh — clean-room attribution gate.
#
# The two early contributors' features must never reappear in this repo. This
# gate fails if ANY of the following is found (the intentional re-add map in
# docs/RE-ADD-FEATURES.md is the only allowed mention chain):
#   1. a contributor identity token in any tracked file;
#   2. a contributor-authored line according to `git blame` (skipped when the
#      tree is not yet a git repo — the fresh single-commit publish is authored
#      solely by the owner);
#   3. a retired-game code identifier in code (docs/history is not scanned).
#
# Usage: bash tools/check_no_contributor_traces.sh
# =============================================================================
set -uo pipefail
cd "$(dirname "$0")/.."

FAIL=0
fail() { echo "  ✗ $1"; FAIL=$((FAIL + 1)); }
pass() { echo "  ✓ $1"; }

ID='bryansucabs|felix-gy|bryan\.suca|felix\.gordillo'
GAMES='charadas|Charadas|DrunkBottle|drunk_bottle|two_lies|TwoLies|2 Lies|2 Mentiras|compass|Compass|Br[uú]jula|botella|local_charades|local_bottle|bottle_board'

# Paths that may legitimately name the retired features (the re-add contract).
ALLOW='docs/RE-ADD-FEATURES.md'
SELF='tools/check_no_contributor_traces.sh'

echo "── clean-room attribution gate ──"

# 1. Identity tokens in content.
HITS=$(grep -rIlE "$ID" . --exclude-dir=.git --exclude-dir=build 2>/dev/null | grep -vE "$ALLOW|$SELF" || true)
if [ -n "$HITS" ]; then fail "contributor identity token in: $(echo "$HITS" | tr '\n' ' ')"; else pass "no contributor identity tokens"; fi

# 2. Contributor-authored blame (only meaningful inside a git repo).
if git rev-parse --git-dir >/dev/null 2>&1; then
  BAD=""
  while IFS= read -r f; do
    # Skip this gate itself (it names the forbidden patterns) and the generated
    # localizations (gen-l10n output; the fresh single-commit import is owner-only).
    case "$f" in lib/l10n/app_localizations*|tools/check_no_contributor_traces.sh) continue ;; esac
    n=$(git blame -- "$f" 2>/dev/null | grep -cE '\((bryansucabs|felix-gy)')
    [ "${n:-0}" -gt 0 ] && BAD="$BAD $f($n)"
  done < <(git ls-files)
  if [ -n "$BAD" ]; then fail "contributor-blamed lines:$BAD"; else pass "no contributor-authored lines (git blame)"; fi
else
  echo "  ⏭  not a git repo — blame check skipped (fresh import is owner-only)"
fi

# 3. Retired-game code identifiers (code only, not the re-add doc / history).
ghits=$(grep -rInE "$GAMES" lib test pubspec.yaml android ios supabase internal cmd tools 2>/dev/null | grep -vE 'RE-ADD-FEATURES|check_no_contributor_traces' || true)
if [ -n "$ghits" ]; then fail "retired-game identifier in code:\\n$ghits"; else pass "no retired-game code identifiers"; fi

echo ""
if [ "$FAIL" -gt 0 ]; then echo "  ✗ clean-room gate FAILED ($FAIL)"; exit 1; fi
echo "  ✓ clean-room gate passed"
