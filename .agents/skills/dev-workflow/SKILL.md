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
   `init-agents-md` first.
2. **Clarify:** Run `grill-prompt` to resolve material ambiguities before
   planning.
3. **Research, Plan & Build:** Use Antigravity's built-in `research` (if broad
   exploration is needed), `/plan` (pause for user approval when non-trivial),
   build, and run the verification commands from `AGENTS.md` until passing.
4. **Clean Up:** Run `no-comments` on the diff to remove workarounds and encode
   any constraint comments.
5. **Review:** Run `code-review` on the diff and address any real issues found.
