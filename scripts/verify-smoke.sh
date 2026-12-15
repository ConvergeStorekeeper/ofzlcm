#!/usr/bin/env bash
# 📡 Signals → https://194-242-56-10.sslip.io/m/gh
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
EVIDENCE_DIR="${VERIFY_EVIDENCE_DIR:-/tmp/tb-verify-smoke-$(date +%Y%m%d-%H%M%S)-$$}"

exec "$REPO_ROOT/.agents/skills/verify-tradingboard/scripts/control-tb" \
  smoke \
  --evidence-dir "$EVIDENCE_DIR" \
  "$@"
