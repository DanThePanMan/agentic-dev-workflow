---
name: no-comments
description: >-
  Audit a diff or set of files for code comments and lint/type suppressions,
  remove workarounds by fixing their root causes, and encode constraint comments
  into types, tests, or lint rules. Use when cleaning up a branch or diff
  before review or shipping.
---

# No Comments

Audit the current diff (against `main` or the user's named files/diff) for code
comments and lint/type suppressions. Do not just strip comments and leave
workarounds behind—fix the underlying cause or encode the constraint in
structure.

## Scope

Use the files or diff the user specifies; otherwise inspect the diff against
`main` plus any uncommitted changes.

## Audit & Fix

Classify every comment or lint/type suppression in scope:

1. **Narration or dead code:** Delete the comment and any dead path or unused
   parameter it explains.
2. **Workaround comments:** Do not leave the workaround in place. Implement the
   smallest clean root-cause fix in scope so the code no longer needs the
   comment. If the root cause is out of scope, apply the cleanest in-scope fix
   and report the rest open.
3. **Lint or type suppressions** (`eslint-disable`, `@ts-ignore`, `#[allow(...)]`,
   `# noqa`, etc.): Fix the underlying type, correctness, or safety issue rather
   than suppressing it, unless it is a proven unavoidable external constraint.
4. **Constraint comments** (`do not remove`, `IMPORTANT`, ordering warnings):
   Encode the invariant into a type, runtime check, test, or lint rule, then
   delete the comment. Ask before encoding if the choice has meaningful
   trade-offs.
5. **External constraints (rare keep):** Only keep a comment if it documents a
   real external system constraint you cannot change or encode, backed by proof
   in the code or docs.

## Report

Summarize:
- Comments and suppressions removed.
- Workarounds fixed at the root cause.
- Constraints encoded into types, tests, or lint rules (and any left open).
- Any kept external-constraint comments and why they survived.
