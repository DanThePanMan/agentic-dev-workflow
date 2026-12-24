# Agentic Dev Workflow

A lean set of Antigravity workspace skills in [`.agents/skills/`](.agents/skills/) designed around modern harness engineering: let the built-in agent handle planning, research, and building, and add skills only where they provide clear leverage.

## The Flow

```text
[New / Existing Repo]
        │
        ▼
  init-agents-md                 (once per repo, or when conventions/commands change)
  + create-verification-skill    (if the app needs a scripted runtime/UI verify-* harness)
        │
        ▼
   grill-prompt ◄──┐             (clarify ambiguities upfront or mid-task)
        │          │
        ▼          │
  Antigravity Built-in:
  research → /plan → build       (reads AGENTS.md; optional: architect, figure-it-out, tdd, show-me-your-work)
        │
        ▼
  Verify (AGENTS.md + verify-*)  (agent drives real app/tests until passing)
        │
        ▼
    no-comments                  (strip workarounds, encode constraints into types/tests/lint)
        │
        ▼
    code-review                  (high-signal pass; optional: blast-radius, interrogate, unslop for docs)
```

> **Triggering:**
> - **Auto-triggering (4 skills):** `init-agents-md`, `grill-prompt`, `no-comments`, and `code-review` can activate automatically when relevant (and run as part of `/dev-workflow`).
> - **Manual-only (`disable-model-invocation: true`):** All 12 `pstack` skills (`create-verification-skill`, `maintain-verification-skill`, `blast-radius`, `correct`, `architect`, `figure-it-out`, `tdd`, `interrogate`, `show-me-your-work`, `ketchup`, `unslop`, `reflect`), plus `wait-what` and `dev-workflow`, only run when you explicitly invoke them (or when `/dev-workflow` calls `create-verification-skill` / `blast-radius`).

### Situational Branches

```text
Need help with...
├── Tricky types / module shape before coding  ──▶ /architect
├── Large migration or open-ended multi-part   ──▶ /figure-it-out
├── Bug fix / feature you want test-first      ──▶ /tdd
├── Long unattended or overnight run           ──▶ /show-me-your-work
├── Stress-testing a risky design or diff      ──▶ /blast-radius or /interrogate
├── Catching up on a long chat                 ──▶ /ketchup
├── Cleaning AI tells from docs / PRs          ──▶ /unslop
└── Turning chat lessons into skill updates    ──▶ /reflect
```

> **Anytime / Ongoing:**
> - **`wait-what`** — stop and get a plain-English (ASD-STE100) re-pitch.
> - **`ketchup`** — catch up on what changed in a long chat and what's waiting on you.
> - **`correct`** — when an agent repeats a mistake in a repo, lock in a structural fix (architecture → types → lint → test) so it cannot happen again.
> - **`reflect`** — mine the chat transcript for durable learnings and update your skills.
> - **`maintain-verification-skill`** — audit and re-sync a repo's `verify-*` skill and feature map after the app evolves.

## Skills

| Skill | When to use | What it does | Link |
| :--- | :--- | :--- | :--- |
| `init-agents-md` | Onboarding a repo or updating rules | Generates or prunes a lean root `AGENTS.md` with verified build/test/lint commands, key paths, and coding/verification rules. | [`SKILL.md`](.agents/skills/init-agents-md/SKILL.md) |
| `create-verification-skill` | Repo lacks a scripted runtime/UI check | Interviews the repo and generates a project-local `verify-<app>` skill (Launch, Doctor, Drive, Evidence, Cleanup) + feature map, and proves it works once. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/create-verification-skill/SKILL.md) |
| `maintain-verification-skill` | After app changes / drift | Audits a project-local `verify-*` skill against source and drives every mapped feature live so verification stays honest. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/maintain-verification-skill/SKILL.md) |
| `grill-prompt` | Rough ideas or ambiguous mid-task requests | Interviews you in rounds (design-tree frontier) with recommended defaults until material ambiguities are resolved. Adapted from `mattpocock/skills`. | [`SKILL.md`](.agents/skills/grill-prompt/SKILL.md) |
| `no-comments` | Before review or shipping | Audits the diff for comments and lint/type suppressions, fixes workarounds at the root cause, and encodes constraint comments into types/tests/lint rules. Adapted from `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/no-comments/SKILL.md) |
| `code-review` | Completed feature, branch, or PR | Single focused pass over the diff and full touched files for bugs, security, edge cases, and spec fit—without redundant subagent loops or style nitpicks. | [`SKILL.md`](.agents/skills/code-review/SKILL.md) |
| `blast-radius` | Risky diffs or shared-code changes | Finds what a change could break *beyond* the diff and proves the core safety fact by running real code. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/blast-radius/SKILL.md) |
| `correct` | Agents keep repeating a mistake | Encodes recurring mistakes into architecture, types, lints, or behavior tests so future agents cannot repeat them. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/correct/SKILL.md) |
| `wait-what` | When an explanation doesn't land | Re-pitches the last message with brief context in ASD-STE100 Simplified Technical English. From `mattpocock/skills`. | [`SKILL.md`](.agents/skills/wait-what/SKILL.md) |
| `dev-workflow` | Full feature (explicitly invoked) | Sequences the full autonomous loop (`init-agents-md` → `grill-prompt` → research/plan/build/verify → `no-comments` → `code-review`). | [`SKILL.md`](.agents/skills/dev-workflow/SKILL.md) |

### Situational Skills (Invoke On-Demand)

| Skill | When to use | What it does | Link |
| :--- | :--- | :--- | :--- |
| `architect` | Non-trivial design / tricky shape | Sketches types, signatures, and module boundaries before writing code. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/architect/SKILL.md) |
| `figure-it-out` | Large migrations / open-ended work | Builds an auditable, hypothesis-driven playbook scaled to the task. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/figure-it-out/SKILL.md) |
| `tdd` | Bug fixes or test-first features | Enforces a red/green TDD loop when you want test-first or regression coverage. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/tdd/SKILL.md) |
| `interrogate` | Stress-testing a design or diff | Runs an adversarial review where only findings proven by a real run survive. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/interrogate/SKILL.md) |
| `show-me-your-work` | Long unattended / overnight runs | Logs a reviewable TSV decision trail (what, why, evidence, result). From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/show-me-your-work/SKILL.md) |
| `ketchup` | Catching up in a long chat | Summarizes what changed since your last message and lists decisions waiting on you. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/ketchup/SKILL.md) |
| `unslop` | Docs, READMEs, PR descriptions | Cuts AI writing tells and filler from prose. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/unslop/SKILL.md) |
| `reflect` | Improving your own skills | Mines the current chat transcript for durable learnings and edits skills accordingly. From `backnotprop/pstack`. | [`SKILL.md`](.agents/skills/reflect/SKILL.md) |

## Built-in Antigravity Capabilities Used

Rather than duplicating native capabilities in custom skills:
- **`research` subagent** handles broad codebase exploration without cluttering the main context window.
- **`/plan` & building** automatically read `AGENTS.md` from the repo root.
- **`browser` subagent** handles web UI checks.

## Recommended Tools

- **`git`** for local diffs, branches, and commits (plus **`gh`** CLI if you want agents reading/creating GitHub PRs and issues).
- **Context7** plugin for up-to-date library and framework docs (especially useful when working across React, Rust, and new languages).
- **[`sync-agents.ps1`](sync-agents.ps1)** to copy `.agents/` into any target repo and add `.agents/` to its `.gitignore`.
