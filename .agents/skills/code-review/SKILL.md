---
name: code-review
description: >-
  Review uncommitted changes, a branch diff, or a pull request for bugs,
  security risks, edge cases, and spec alignment. Use when the user asks to
  review code, a diff, or a PR.
---

# Code Review

Review code changes in a single focused pass at a natural checkpoint (a
completed feature, branch, or pull request)—not after every intermediate step.

## Scope

Determine what to review from the user's request:
- **Uncommitted changes:** `git diff` and `git diff --cached` (plus untracked files).
- **Branch or commit range:** `git diff <base>...HEAD` or `git show <ref>`.
- **Pull request:** `gh pr view <id>` and `gh pr diff <id>`.

If the diff is empty, stop and tell the user.

## Context

Read the full files touched by the diff—never review a diff in isolation. Check
any local project conventions (`AGENTS.md`, `CONTRIBUTING.md`, or
`CODING_STANDARDS.md`) and the originating spec or issue if one exists.

## What to Look For

Focus on issues that matter in production, in priority order:

1. **Correctness & Logic:** Broken control flow, off-by-one errors, unhandled
   async/error paths, and mismatches against the requested behavior or spec.
2. **Security & Trust Boundaries:** Injection risks, missing auth/permission
   checks, unsafe data handling, or exposed secrets.
3. **Edge Cases & Resource Safety:** Null/empty inputs, race conditions, state
   corruption, and unclosed resources.
4. **Maintainability & Fit:** Unnecessary complexity, divergence from the
   repository's established patterns, or comments in code (especially comments
   that document workarounds and risk being treated as rules).

## Signal Over Noise

- Only report findings you are confident are real issues backed by the code you
  read. Drop speculative concerns and low-confidence guesses.
- Skip formatting, naming nitpicks, or style preferences that automated linters
  or formatters handle.
- Do not repeat or re-verify already-settled checks.

## Output

Group findings by severity (`Bug`, `Security`, `Edge Case`, `Maintainability`).
For each finding, include:
- **Location:** `file:line`
- **Issue:** What is wrong and why it fails.
- **Fix:** A concrete code change or clear direction.

If there are no material issues, say so plainly and note what was checked.
