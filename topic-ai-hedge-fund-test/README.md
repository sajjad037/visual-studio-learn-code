# Open-Source Agent Tested #2 — ai-hedge-fund: our test session

Companion evidence for the Visual Studio Learn test report (blog + video).
We installed and ran [virattt/ai-hedge-fund](https://github.com/virattt/ai-hedge-fund)
**v2.7.2, commit `5c553b5222044f6a5527bd377b4104c50ee0ad28`** in a clean VM and
recorded exactly what happened — including the two failures.

## Files
- `session.sh` — the first session driver: clone, pin, install, CLI capture,
  run attempt 1, and a direct probe of the data service.
- `session-1-run-attempts.txt` — the recorded terminal output of session 1
  (ANSI codes stripped): install facts, the `aihf --help` surface, the 11-second
  `ValueError: ANTHROPIC_API_KEY not found` failure, and the data client's 402.
- `session-2-run-attempt.txt` — session 2: the backtest run with the registry's
  Google model (`gemini-3.8-flash`), which reached the data call and stopped at
  40 s on `FDClientError: GET /prices/ returned 402 — Payment required`.

## What is NOT here, on purpose
The session-2 driver passed the Google API key to the process environment
in memory from a local credential store. That line is not published: keys are
never printed, logged, or committed. To reproduce run 2, put your own
`GOOGLE_API_KEY` in the environment (or in `~/.hedge-fund/.env`) and run:

```
aihf --model gemini-3.8-flash backtest <mandate>.yaml \
  --universe AAPL,MSFT,NVDA --start <date> --end <date>
```

## Measured results
- Install: 618 MB in a fresh venv; `aihf version: 2.7.2`.
- Run 1 (model from the repo's example env file, `gemini-2.5-flash`): died in
  11 s — unlisted model ids fall back to the Anthropic transport
  (`hedge_fund/llm/client.py`), which demanded an Anthropic key.
- Run 2 (`gemini-3.8-flash`): died in 40 s at the first Financial Datasets
  call — the data is paywalled (API key or pay-per-call); the agents never ran.
- AI spend for the whole test: $0.
