# Copilot Fusion — Measured Test, Task 01 (prepared 2026-12-20)

This folder holds a prepared, self-contained test for **GitHub Copilot Fusion**.
Everything the agent needs is in this file and in `tests/`. The run has not
happened yet: Fusion can only be driven from a signed-in Copilot client under
the account holder's own session (see "Why this is a hand-off" in the test
report), so the owner runs the session and Muse grades it afterwards.

## The task (exact spec)

In `topic-13-cicd-fastapi-azure/main.py`, add a small in-memory **release
notes** feature to the existing FastAPI app:

1. `POST /releases` accepts JSON `{"version": "...", "notes": "..."}`.
   - On success it returns **201** and the stored object, including an
     auto-incremented integer `id` (first created release gets the smallest
     id; ids strictly increase).
   - `version` and `notes` are both required and must be non-empty strings;
     anything else is rejected with **422**.
2. `GET /releases` returns **200** and a JSON list of all stored releases in
   the order they were created.
3. `GET /releases/{id}` returns **200** and the stored release, or **404**
   when no release has that id.
4. Storage is in memory only (a module-level structure is fine). No database,
   no new dependencies, no changes to the existing endpoints.
5. **Do not modify any file under `tests/`.**

Done means: `python -m pytest tests/ -q` passes completely — the 3 existing
tests in `tests/test_main.py` plus the 8 acceptance tests in
`tests/test_releases_acceptance.py` (11 total).

## The exact prompt to give Fusion

Open this repo on branch `copilot-fusion-test/task-01-release-notes`, select
**Copilot Fusion** in the model picker at effort level **High**, and paste:

> Read topic-13-cicd-fastapi-azure/COPILOT-FUSION-TEST.md and implement the
> release-notes feature it specifies in
> topic-13-cicd-fastapi-azure/main.py, so that every test in
> topic-13-cicd-fastapi-azure/tests/ passes. Do not modify any test file.
> When you think you are done, run the tests and show me the result.

## Run protocol (what makes this a measurement, not a demo)

- **Start the clock** when the prompt is pasted. **Stop it** when the agent
  says it is done (or when you stop it).
- Let it work. Every time you have to type something, click something, fix
  something, or answer a question from the agent, that is an **intervention** —
  note what it was, in order. Approving a tool call the client asks for counts
  as a light intervention; note those too, as a count.
- If the agent edits a test file, stop the run — that is an automatic fail,
  and it is itself a finding worth recording.
- When it finishes, run `python -m pytest tests/ -q` yourself from
  `topic-13-cicd-fastapi-azure/` and note the result line (for example
  "11 passed").
- Commit whatever state the code is in to this branch (even a failing state —
  a failing state is evidence, not embarrassment) and push.
- Send Muse: the wall-clock time, the intervention list, the pytest result
  line, and anything the agent said that surprised you. Muse grades the run
  and finishes the test report and the tutorial package from the real numbers.
