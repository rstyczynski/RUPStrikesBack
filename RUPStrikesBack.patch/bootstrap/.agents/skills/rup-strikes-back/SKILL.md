---
name: rup-strikes-back
description: Run the RUP Strikes Back planning or sprint workflow, or handle upstream method proposals and releases, on explicit request.
---

# RUP Strikes Back for Codex

Use this skill for an explicit RUP planning or sprint request, or a request to propose or release changes to the shared method.

## Upstream method contributions

When asked to propose, review, implement, or release a shared method change, read
the upstream `CONTRIBUTING.md`. From a downstream project, use the link in the
local patch README and follow any successor branch it identifies. Confirm the
designated branch and its current tip upstream before preparing an
implementation. Use the downstream pin to identify the proposal's source
revision.

Work in a separate method checkout or worktree. Follow the guide to register
the proposed files under `proposals/<id>/`, verify the previous release tag,
and record each change's compatibility impact and SemVer classification.

Local registration is sufficient. When the contributor authorizes submission,
use a topic branch in their fork and open a proposal-only PR against the
designated upstream methodology branch with only `proposals/<id>/` in the
diff. Keep the downstream pin and sprint unchanged.

Record the RUPStrikesBack maintainer's approval of the scope, version, and
branch point before creating a release branch or applying any proposal.
Obtain the maintainer's approval of the verified final commit before tagging
it. Intake or submission alone leaves the release pending.

## Sources of truth

Use these sources for downstream planning and sprint work at the project's
pinned method revision.

- `BACKLOG.md` defines Product Owner priorities and backlog-item acceptance signals.
- `PLAN.md` defines sprint selection, status, mode, and test/regression expectations.
- `RUPStrikesBack/.claude/commands/` and `RUPStrikesBack/rules/` are the canonical RUP Strikes Back agentic method.
- When present, `RUPStrikesBack.patch/` is an optional local wrapper over that method. Its root `RUP_patch.md` is the compatibility entry point for `RUPStrikesBack.patch/RUP_patch.md`, which supplies local policies and overrides.

Read the applicable adapter reference and the canonical RUP Strikes Back procedure it identifies before acting. When the optional wrapper is present, read its root `RUP_patch.md` and `RUPStrikesBack.patch/RUP_patch.md` first, then apply the local patch where it refines or overrides the source procedure.

## Codex wrapper behavior

Codex acts as the cycle manager. The RUP roles are responsibilities and quality gates, not mandatory long-lived or parallel subagents. Use Codex subagents only for independent, bounded work that does not edit the same artifacts.

## Mandatory artifact routing

Before a RUP-managed artifact is changed, read the specialized skill for that
artifact in addition to this routing skill:

- `BACKLOG.md`: [rup-backlog](../rup-backlog/SKILL.md)
- `PLAN.md` or a sprint status: [rup-sprint](../rup-sprint/SKILL.md)
- `PROGRESS_BOARD.md`: [rup-progress](../rup-progress/SKILL.md)

For a request that changes more than one of these artifacts, read every
applicable specialized skill before editing. These skills are thin adapters to
the canonical procedures; they do not replace the local patch or the RUP
method.

Start a cycle only when the user explicitly requests it and exactly one sprint is marked `Status: Progress`. If no sprint is active, report the condition and ask the Product Owner to select one. Do not change a sprint’s status merely because it is discussed.

In `managed` mode, stop at every manager-defined Product Owner approval or material ambiguity. In `YOLO` mode, apply the local patch when present and document decisions as the method requires; never expand the user’s authority or bypass external-action approvals.

For planning, backlog, or sprint-status work, use [manager.md](references/manager.md) and, when present, the local patch without executing a sprint cycle unless asked. For execution, read the manager adapter and then only the phase adapters selected by the iteration profile:

- [contract-and-analysis.md](references/contract-and-analysis.md)
- [design-and-test.md](references/design-and-test.md)
- [construction.md](references/construction.md)
- [quality-and-wrap-up.md](references/quality-and-wrap-up.md)

## Scope boundary

Do not copy submodule `AGENTS.md`, `HUMANS.md`, or Claude commands into the project root. Do not treat source-repository instructions as authorization to push remotely, create external repositories, or change project scope.
