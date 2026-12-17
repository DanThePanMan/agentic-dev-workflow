# Agentic Dev Workflow

A lean set of Antigravity workspace skills in [`.agents/skills/`](.agents/skills/) designed around modern harness engineering: let the built-in agent handle planning, research, and building, and add skills only where they provide clear leverage.

## The Flow

```text
[New / Existing Repo]
        │
        ▼
  init-agents-md          (once per repo, or when conventions/commands change)
        │
        ▼
   grill-prompt ◄──┐      (clarify ambiguities upfront or mid-task)
        │          │
        ▼          │
  Antigravity Built-in:
  research → /plan → build  (reads AGENTS.md automatically)
        │
        ▼
    no-comments           (strip workarounds, encode constraints into types/tests/lint)
        │
        ▼
    code-review           (single high-signal pass for bugs, security, edge cases, spec fit)
```

> **Anytime:** invoke **`wait-what`** to stop and get a plain-English (ASD-STE100) re-pitch with context.

## Skills

| Skill | When to use | What it does | Link |
| :--- | :--- | :--- | :--- |
| `init-agents-md` | Onboarding a repo or updating rules | Generates or prunes a lean root `AGENTS.md` with verified build/test/lint commands, key paths, and coding rules (no comments, shallow layers). | [`SKILL.md`](.agents/skills/init-agents-md/SKILL.md) |
| `grill-prompt` | Rough ideas or ambiguous mid-task requests | Interviews you in rounds (design-tree frontier) with recommended defaults until material ambiguities are resolved. Adapted from `mattpocock/skills`. | [`SKILL.md`](.agents/skills/grill-prompt/SKILL.md) |
| `no-comments` | Before review or shipping | Audits the diff for comments and lint/type suppressions, fixes workarounds at the root cause, and encodes constraint comments into types/tests/lint rules. Adapted from `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/no-comments/SKILL.md) |
| `code-review` | Completed feature, branch, or PR | Single focused pass over the diff and full touched files for bugs, security, edge cases, and spec fit—without redundant subagent loops or style nitpicks. | [`SKILL.md`](.agents/skills/code-review/SKILL.md) |
| `wait-what` | When an explanation doesn't land | Re-pitches the last message with brief context in ASD-STE100 Simplified Technical English. From `mattpocock/skills`. | [`SKILL.md`](.agents/skills/wait-what/SKILL.md) |
| `dev-workflow` | Full feature (explicitly invoked) | Sequences the full loop (`init-agents-md` → `grill-prompt` → research/plan/build/verify → `no-comments` → `code-review`). | [`SKILL.md`](.agents/skills/dev-workflow/SKILL.md) |

## Built-in Antigravity Capabilities Used

Rather than duplicating native capabilities in custom skills:
- **`research` subagent** handles broad codebase exploration without cluttering the main context window.
- **`/plan` & building** automatically read `AGENTS.md` from the repo root.
- **`browser` subagent** handles web UI checks.

## Recommended Tools

- **`git`** for local diffs, branches, and commits (plus **`gh`** CLI if you want agents reading/creating GitHub PRs and issues).
- **Context7** plugin for up-to-date library and framework docs (especially useful when working across React, Rust, and new languages).
