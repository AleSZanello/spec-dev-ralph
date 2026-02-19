#!/usr/bin/env bash
set -euo pipefail

# ──────────────────────────────────────────────
# Ralph Run — Two-Phase Automation
# Phase 1: Generate all missing spec files
# Phase 2: Build all pending specs
# ──────────────────────────────────────────────
#
# Usage:
#   ralph/run.sh                  — Generate ALL specs, then build ALL
#   ralph/run.sh 5 5              — Generate 5 specs, then build 5
#   ralph/run.sh 0 3              — Skip specs, build 3
#   ralph/run.sh 15 0             — Generate 15 specs, skip build
#   ralph/run.sh spec             — Only generate specs (all remaining)
#   ralph/run.sh spec 5           — Only generate 5 specs
#   ralph/run.sh build            — Only build (all remaining)
#   ralph/run.sh build 3          — Only build 3

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Handle named modes
if [[ "${1:-}" == "spec" ]]; then
  "$SCRIPT_DIR/loop.sh" spec "${2:-0}"
  exit 0
elif [[ "${1:-}" == "build" ]]; then
  "$SCRIPT_DIR/loop.sh" build "${2:-0}"
  exit 0
fi

SPEC_COUNT="${1:-0}"
BUILD_COUNT="${2:-0}"

spec_label="all remaining"
build_label="all remaining"
[[ "$SPEC_COUNT" -gt 0 ]] && spec_label="$SPEC_COUNT"
[[ "$BUILD_COUNT" -gt 0 ]] && build_label="$BUILD_COUNT"

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Ralph Run — Full Pipeline"
echo "  Phase 1: Generate specs ($spec_label)"
echo "  Phase 2: Build specs ($build_label)"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Phase 1: Spec generation (skip if explicitly set to 0 via first arg)
if [[ -z "${1:-}" || "$SPEC_COUNT" -ne 0 || -z "${1:-}" ]]; then
  echo ""
  echo "═══ PHASE 1: SPEC GENERATION ═══"
  "$SCRIPT_DIR/loop.sh" spec "$SPEC_COUNT"
fi

# Phase 2: Build (skip if explicitly set to 0 via second arg)
if [[ -z "${2:-}" || "$BUILD_COUNT" -ne 0 ]]; then
  echo ""
  echo "═══ PHASE 2: BUILD ═══"
  "$SCRIPT_DIR/loop.sh" build "$BUILD_COUNT"
fi

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  Ralph Run complete."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
