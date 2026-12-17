---
name: init-agents-md
description: >-
  Generate or refine a lean, high-signal AGENTS.md file at the repository root.
  Use when onboarding an agent to a repo or when the user asks to create or
  update AGENTS.md.
---

# Init AGENTS.md

Create (or prune and update) a concise `AGENTS.md` at the repository root so
agents get the exact facts they need without bloating every context window.

## 1. Inspect the Repository

Check the actual repo before writing anything:
- Read project manifests and scripts (`package.json`, `pyproject.toml`,
  `Cargo.toml`, `Makefile`, CI workflows, etc.) to find real build, test, and
  lint commands.
- Scan top-level directories to identify key entry points and module boundaries.
- Check if `AGENTS.md`, `GEMINI.md`, `CLAUDE.md`, or `CONTRIBUTING.md` already
  exist so you update rather than duplicate.

## 2. Draft a Lean `AGENTS.md`

Keep it short (aim for under ~100 lines) and include only what an agent cannot
easily infer from reading code:

- **Project Overview:** 1–2 sentences on what the project does and its stack.
- **Commands:** Exact commands for build, test (including running a single test),
  lint, and typecheck.
- **Key Paths & Structure:** High-level map of important directories, entry
  points, and naming conventions (not a full file tree). If the repo's
  structure or lint checks have gaps that make code hard to trace, suggest
  improvements or wire up structural lint rules rather than documenting chaos.
- **Repo-Specific Conventions & Gotchas:** Non-obvious rules, boundaries, or
  sharp edges. Include core workflow rules:
  - Write no comments in code so workarounds don't get treated as rules.
  - Keep layers shallow, collapse one-caller wrappers, and use clear,
    self-explanatory file and symbol names.
  - Run the relevant tests, typecheck, and lint after edits and fix failures
    before finishing. Verify runtime and UI behavior yourself (via
    integration/E2E tests, the `browser` subagent, or driving the app/API
    directly)—do not punt checks to manual testing unless a hard environment
    boundary prevents running them.
  Point to deeper docs (`docs/...`) via links instead of pasting them inline.

## 3. What to Leave Out

- Generic coding advice or framework basics the model already knows.
- Formatting rules that automated linters/formatters already enforce.
- Instruction boosters (`MUST`, `CRITICAL`, `IMPORTANT`) or rigid step-by-step
  rituals.

## 4. Verify

- Confirm every file path, directory, and command written in `AGENTS.md`
  actually exists in the repository.
- If updating an existing `AGENTS.md`, prune stale or redundant rules rather
  than only appending.
