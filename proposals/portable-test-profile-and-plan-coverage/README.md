# Portable planning and native-technology guidance

This proposal draws on a downstream RUP wrapper that tailored its Inception
and Elaboration plan and documented project-specific technology responsibilities.
The submitted files are sanitized adaptations. Each can be considered
independently.

## Source and release baseline

The originating method revision is
`51181f1ce60903f9ff6306f5c9f0793d7e6e5063`. The downstream wrapper was
subsequently reconciled against 2.2.0, pinned at
`313d105535db7d6fb681c9b3cdf853d7c4b98bb9`. Its local policy differs from
the bundled wrapper in sections P0.1, P1.1 and P1.4. The entries below cover
all three sections, including the project-specific scheduling and
documentation changes through sanitized examples. Project identifiers,
original internal paths and assignments, preferences, and raw evidence are
excluded from the proposal files.

The published `2.2.0` tag and designated `release/2.2.0` branch both
resolve to `313d105535db7d6fb681c9b3cdf853d7c4b98bb9`. The peeled tag,
remote branch, and separate local checkout agree. The baseline-to-branch
commit range and tree diff are empty. The bundled release plan still describes
publication as pending. The published Git tag establishes the baseline for
this review. [Upstream contribution guide](../../CONTRIBUTING.md) ·
[2.2.0 release plan](../releases/2.2.0.md)

## TPD-01 · Anchor test-profile readiness to the accepted plan

**PATCH.** Recommend including this correction to the bundled wrapper's
guidance. The downstream source is P0.1. Upstream P0.1 already requires
readiness before the first code-bearing sprint, then names “Sprint 2” in the
sentence that rules out placeholders. The downstream experience shows why a
fixed label is brittle when an iteration plan is tailored. The proposed
wording references the applicable planned iteration and preserves the existing
readiness gate, earlier checkpoints, and artifact formats.
[Sanitized input](files/test-profile-deadline.md) ·
[Bundled wrapper P0.1](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p01-initialize-process-artifacts-when-needed)

**Dependencies.** Existing sprint plan, test profile, and bootstrap acceptance
criteria. No dependency on BPC-01.

**Acceptance.** Review the stock bootstrap plan and a synthetic tailored plan
with a differently named or ordered first code-bearing iteration. The guidance
identifies the intended iteration in each, respects a separately approved
earlier checkpoint, and treats a profile containing only placeholders as
incomplete. The stock template's Elaboration checkpoint retains its effect.
[Bootstrap backlog](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/bootstrap/BACKLOG.md)

## BPC-01 · Offer an optional Lifecycle Objectives coverage review

**MINOR.** Recommend offering a read-only review of Product Owner-approved
scope against named sprint assignments and documented deferrals. The downstream
source is P1.1. The existing sprint validation checks that assigned IDs exist
and that an item is not assigned to more than one active sprint. The proposed
review adds the reverse check for approved scope and makes gaps visible before
the Lifecycle Objectives decision. Existing planning, artifact formats, and
approval paths continue to work without the review.
[Sanitized input](files/backlog-plan-coverage.md) ·
[Existing sprint validation](../../.claude/commands/sprint.md#validation)

**Dependencies.** The current backlog and sprint plan, plus a Product Owner
decision defining the scope to review. No dependency on TPD-01.

**Acceptance.** Use a synthetic backlog and plan with four items. One is
approved and assigned, one is approved and unassigned, one has a documented
Product Owner deferral with a rationale, and one is an unapproved proposal.
The review reports only the unassigned approved item as a gap, lists the
deferred item with its rationale, and leaves the backlog, plan, and progress
board byte-for-byte unchanged. An iteration that skips this optional review
uses the current workflow.

## LPR-01 · Describe plan refinement by lifecycle checkpoint

**PATCH.** Recommend adapting P1.1's restatement of the lifecycle milestones
as a clarification to the existing tailoring policy. Keep the standard
bootstrap sequence valid and explain how Inception revises the plan against
requirements and risks, how Elaboration revises the remaining plan using
validation evidence, and how subsequent iterations continue refining it.
This addresses the local replacement of fixed sprint references with
lifecycle milestones. [Sanitized input](files/lifecycle-plan-refinement.md) ·
[Bundled wrapper P1.1](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p11-use-progressive-plan-refinement-as-a-first-class-outcome)

**Dependencies.** Existing lifecycle checkpoints and the locally accepted
iteration plan. No dependency on another proposal item.

**Acceptance.** Use the stock schedule and a tailored schedule with multiple
Elaboration iterations. Both can identify the initial plan, Inception
refinement and Lifecycle Objectives decision, and the evidence that supports
Lifecycle Architecture. Existing approval and transition rules still apply.

## AVP-01 · Offer a planning example for architecture-validation projects

**MINOR.** Recommend an optional example or reusable planning pattern based
on the project-specific P1.1 paragraph. Group approved use cases into
Elaboration experiments, retain their accepted criteria, and use the evidence
and Product Owner's Lifecycle Architecture decision to guide Construction.
The sanitizer replaces the original domain and sprint assignments with a
generic use-case example. [Sanitized input](files/architecture-validation-planning.md)

**Dependencies.** Approved use-case backlog and acceptance criteria, a
project whose accepted phase objective is architecture validation, and the
existing Lifecycle Architecture decision. No dependency on another
proposal item.

**Acceptance.** In an example with two related use cases and different
architecture risks, the plan names which iteration validates each risk and
refers to the original backlog criteria. Construction assignments follow
the recorded evidence and decision. The example remains optional and
preserves the stock bootstrap flow.

## NTS-01 · Clarify the all-sprint scope of native technology ownership

**PATCH.** Recommend making the existing P1.4 requirement schedule-neutral.
The local opening applies it to every sprint and drops an upstream example
tied to a specific sprint ID. Retain the native ownership, escalation, and
approval rules already in P1.4. [Sanitized input](files/native-technology-sprint-scope.md) ·
[Bundled wrapper P1.4](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p14-use-core-technologies-in-their-native-areas)

**Dependencies.** The current P1.4 policy. Independent of NTT-01.

**Acceptance.** Read the updated rule in a stock project and a project with
different sprint labels. Both identify the same all-sprint obligation and
the same escalation path, with no change to approvals or artifact formats.

## NTT-01 · Offer links from the policy to requirements and architecture

**MINOR.** Recommend documenting the P1.4 change to its source references
as an optional downstream traceability pattern. Link the maintained
requirements statement and architecture responsibility boundaries. A link
to broader project instructions remains available when the project maintains
such instructions. The pattern keeps the concrete locations local and
introduces no required document or heading. [Sanitized input](files/native-technology-traceability.md)

**Dependencies.** Existing authoritative downstream requirements and
architecture, where available. Independent of NTS-01.

**Acceptance.** In a sample project with both sources, a reviewer can
navigate from the policy to the requirement and to the responsible
technology for a named operation. In a lightweight project without those
documents, the existing workflow remains valid. Links to optional broader
policy resolve when supplied.

## Evidence and decisions

The downstream plan uses phase-based sprint names and assigns approved work
across multiple Elaboration iterations. Its documentation audit identifies
the test profile as part of the Inception baseline. This demonstrates that
the proposed guidance addresses actual tailoring. It does not establish that
an upstream implementation or either acceptance scenario has passed.

All six change decisions are pending. Recommend considering each item
individually, including changes whose value is a portable example or a
clarification of an existing rule. If all six are selected and the verified
baseline still holds, the provisional version is **2.3.0**. Any selection
that includes a MINOR item also implies **2.3.0**. A selection limited to
PATCH items would support **2.2.1**. Making any new optional practice
mandatory would require a fresh compatibility assessment. The maintainer
should record the decision and rationale for each item and approve the
selection, branch point, and version before implementation.

## Maintainer decisions for 2.3.0

The maintainer approved the reviewed dispositions on 2026-12-04. See the
[2.3.0 release plan](../releases/2.3.0.md).

| ID | Decision | Rationale |
| --- | --- | --- |
| TPD-01 | Approved | Keep the readiness gate and resolve its deadline from the accepted plan. |
| BPC-01 | Approved | Offer the missing reverse coverage check as an optional, read-only review. |
| LPR-01 | Approved | Map existing lifecycle decisions to stock and tailored schedules. |
| AVP-01 | Deferred | The existing prototype workflow and accepted lifecycle clarification cover the core behavior. Revisit with a worked example that connects distinct risks to Construction decisions. |
| NTS-01 | Approved | Remove the schedule-specific example while retaining native ownership and escalation. |
| NTT-01 | Rejected for shared release scope | Keep concrete requirements and architecture links as a downstream practice under existing traceability guidance. |
