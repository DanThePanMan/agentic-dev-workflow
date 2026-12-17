---
name: plan-and-build
description: >-
  Turn clarified requirements into a concise implementation plan, build the
  changes, and verify them with tests or checks. Use when moving from a
  clarified idea or spec into implementation.
---

# Plan and Build

Move from agreed requirements to working, verified code without unnecessary
ceremony.

## 1. Gather Context

Before writing any plan, inspect the codebase enough to ground your approach in
reality rather than assumptions:
- Search for the relevant entry points, callers/callees, types, and existing
  helpers.
- Read the surrounding code and tests to understand current behavior, edge-case
  guards, and conventions.
- Check project rules or docs (`AGENTS.md`, `GEMINI.md`, `CONTRIBUTING.md`) if
  present.

## 2. Plan

- For small, straightforward changes, keep the plan mental or a few bullets.
- For larger or multi-file work, write a short plan covering:
  - **Files to change** and what each change does.
  - **Verification** (which tests, build, or checks will prove it works).
- Pause for user confirmation only if the approach has meaningful trade-offs or
  risk.

## 3. Build

- Implement the plan cleanly, reusing existing helpers and conventions.
- Organize files and names so any reader can trace them quickly: keep layers
  shallow, collapse one-caller wrappers, and use clear, self-explanatory file
  and symbol names. Follow clean existing conventions, or propose/apply
  structure and naming improvements if the existing layout is tangled.
- Write no comments in code—use clear naming and structure instead, so
  workarounds don't get documented and mistaken for intentional rules.
- Keep changes scoped to the task; avoid unrelated refactors.
- If a blocker or surprise invalidates the plan, stop and re-align with the
  user instead of guessing.

## 4. Verify

- Run the relevant tests, linter, or build after your final edit.
- Only report checks as passing if you ran them and observed them pass.
- Summarize what changed, what was verified, and note when it is ready for
  `code-review`.
