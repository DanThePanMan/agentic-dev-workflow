---
name: dev-workflow
description: >-
  Run the full feature development workflow end-to-end: ensure AGENTS.md,
  clarify with grill-prompt, research/plan/build/verify, clean up with
  no-comments, and finish with code-review. Use only when explicitly invoked for
  a full feature or multi-step task.
disable-model-invocation: true
---

# Dev Workflow

Run the end-to-end feature workflow in order, using the existing skills without
repeating their rules here:

1. **Repo Context:** If `AGENTS.md` is missing at the repo root, run
   `init-agents-md` first. If the repo has a user-facing app/CLI/service and no
   `verify-*` skill exists yet, run `create-verification-skill` when runtime
   verification needs a harness.
2. **Clarify:** Run `grill-prompt` to resolve material ambiguities before
   planning.
3. **Research, Plan, Build & Verify (Autonomous):** Once `grill-prompt` settles
   the direction, proceed without pausing for plan or intermediate approvals:
   use Antigravity's built-in `research` (if broad exploration is needed),
   plan, build, and run the verification commands from `AGENTS.md` (and any
   project-local `verify-*` skill) until passing. Verify runtime and UI behavior
   yourself (tests, `verify-*`, `browser` subagent, or driving the app/API
   directly) rather than punting to manual testing. Only block on the user for
   irreversible actions (e.g., force-push, deleting data) or a surprise that
   invalidates the agreed goal.
4. **Clean Up:** Run `no-comments` on the diff to remove workarounds and encode
   any constraint comments.
5. **Review:** Run `code-review` on the diff (and `blast-radius` if the change
   has risky downstream impact) and address any real issues found.

If a situational skill clearly fits at any stage (e.g., `/architect` for tricky
types/shape, `/figure-it-out` for a large migration, `/tdd` for test-first
work, `/show-me-your-work` for long unattended runs, `/interrogate` for
stress-testing, or `/unslop` for docs), briefly suggest it to the user—do not
run it uninvited.
