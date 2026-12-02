#!/bin/bash
# Hands-on session for the ai-hedge-fund test — run under `script` (see evidence/).
# Everything here is the REAL session: real install, real CLI, real run attempt.
cd "$(dirname "$0")"
export HOME="$PWD/home"
mkdir -p "$HOME"
export PATH="$PWD/venv/bin:$PATH"
export COLUMNS=110
# Google LLM key: supply your own in the environment before running
# (export GOOGLE_API_KEY=...). The original session fetched it from a
# local credential store, in memory only; that line is not published -
# keys and credential plumbing are never committed (see README).
export GOOGLE_API_KEY="${GOOGLE_API_KEY:?set GOOGLE_API_KEY to your own Google API key first}"
if [ -n "$GOOGLE_API_KEY" ]; then echo "GOOGLE_API_KEY: set (value not shown)"; else echo "GOOGLE_API_KEY: NOT SET"; fi
echo "FINANCIAL_DATASETS_API_KEY: ${FINANCIAL_DATASETS_API_KEY:+set}${FINANCIAL_DATASETS_API_KEY:-NOT SET}"

echo; echo "=== \$ aihf --help ==="
aihf --help

echo; echo "=== \$ aihf backtest --help ==="
aihf backtest --help | head -20

echo; echo "=== the team sheet: hedge_fund/signals/__init__.py (registry) ==="
sed -n '16,25p' repo/hedge_fund/signals/__init__.py

echo; echo "=== where every run starts: hedge_fund/run.py ==="
sed -n '225,229p' repo/hedge_fund/run.py

echo; echo "=== THE RUN ATTEMPT ==="
echo "\$ aihf --model gemini-2.5-flash backtest example.yaml --universe AAPL,MSFT,NVDA --start 2026-11-03 --end 2026-11-28"
SECONDS=0
timeout 120 aihf --model gemini-2.5-flash backtest repo/hedge_fund/fund/example.yaml \
  --universe AAPL,MSFT,NVDA --start 2026-11-03 --end 2026-11-28 </dev/null
echo "BACKTEST_EXIT=$? ELAPSED=${SECONDS}s"

echo; echo "=== the same wall, one level down (data client, no key) ==="
python3 - <<'EOF'
from hedge_fund.data.client import FDClient
try:
    with FDClient() as fd:
        snap = fd.get_snapshot("AAPL")
    print("snapshot:", snap)
except Exception as e:
    print(f"{type(e).__name__}: {e}")
EOF
echo "=== session end ==="
