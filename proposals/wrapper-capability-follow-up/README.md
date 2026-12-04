# Wrapper capability follow-up

Follow-up to [rstyczynski/RUPStrikesBack#1](https://github.com/rstyczynski/RUPStrikesBack/pull/1). This record gives the maintainer a decision on capabilities that the earlier review of downstream edits did not surface. The [full inventory](inventory.md) covers the entire wrapper, including hidden bootstrap adapters, before classifying individual capabilities. The [sanitized review scenarios](files/compatibility-cases.md) are proposed acceptance evidence.

## Source and release baseline

- **Originating method revision:** [`51181f1ce60903f9ff6306f5c9f0793d7e6e5063`](https://github.com/rstyczynski/RUPStrikesBack/tree/51181f1ce60903f9ff6306f5c9f0793d7e6e5063/RUPStrikesBack.patch). The first committed downstream copy matched all 25 bundled files byte for byte. That revision is an ancestor of the published baseline.
- **Published baseline, current downstream pin and proposal branch point:** [`313d105535db7d6fb681c9b3cdf853d7c4b98bb9`](https://github.com/rstyczynski/RUPStrikesBack/tree/313d105535db7d6fb681c9b3cdf853d7c4b98bb9/RUPStrikesBack.patch). The annotated [`2.2.0` tag](https://github.com/rstyczynski/RUPStrikesBack/tree/2.2.0), its peeled commit, remote [`release/2.2.0`](https://github.com/rstyczynski/RUPStrikesBack/tree/release/2.2.0), and the separate checkout agree. The tag is published in Git. GitHub has no corresponding Release object, and the checked-in plan still says publication is pending. The release tag to branch-point commit range and tree diff are empty. [Contribution guide](../../CONTRIBUTING.md) · [2.2.0 release plan](../releases/2.2.0.md)
- **Complete comparison:** The working wrapper has 27 files, all matching its tracked copy. Against origin, 19 are identical, six modified, and two added. Against the 2.2.0 bundle, 26 are identical and one differs. The seven other changes since origin are inherited release changes. The single differing file has edits in P0.1, P1.1, and P1.4, all mapped to PR #1 below. The inventory includes inherited capabilities and internal conflicts that a diff filter would miss. [Origin-to-tag comparison](https://github.com/rstyczynski/RUPStrikesBack/compare/51181f1ce60903f9ff6306f5c9f0793d7e6e5063...2.2.0)

The review used the public repository's issue/PR list, PR #1 reviews and comments, bundle-introduction and release-commit history, the tag, the release plan, and the method backlog, plan, and board. The 2.2.0 plan records item-level scope approval for [proposal intake and controlled upgrade](../releases/2.2.0.md#rup-strikes-back-220-release-plan). The release plan's baseline approval and the commits and tag establish provenance and distribution. The reviewed records contain no explicit item-level maintainer decision for BASE-01 or BASE-02. Local Product Owner language in the bundle governs its local example. Separate downstream product artifacts, preferences, and raw evidence were summarized only where relevant. The comparisons and source checks establish documented behavior. The scenarios below remain prospective implementation checks.

## PR #1 coverage

Use the original PR for decisions on these six items. The stable IDs, scope, and classifications come from its [proposal record](https://github.com/rstyczynski/RUPStrikesBack/blob/99696ce0322ba84fc2220399fa2fdb8614da2a94/proposals/portable-test-profile-and-plan-coverage/README.md). PR #1 was open with its six decisions pending when checked.

- **[TPD-01](https://github.com/rstyczynski/RUPStrikesBack/blob/99696ce0322ba84fc2220399fa2fdb8614da2a94/proposals/portable-test-profile-and-plan-coverage/README.md#tpd-01--anchor-test-profile-readiness-to-the-accepted-plan)** (PATCH), P0.1. Use the planned code-bearing iteration and preserve any earlier accepted test-profile gate.
- **[LPR-01](https://github.com/rstyczynski/RUPStrikesBack/blob/99696ce0322ba84fc2220399fa2fdb8614da2a94/proposals/portable-test-profile-and-plan-coverage/README.md#lpr-01--describe-plan-refinement-by-lifecycle-checkpoint)** (PATCH), P1.1. Explain refinement through lifecycle checkpoints.
- **[BPC-01](https://github.com/rstyczynski/RUPStrikesBack/blob/99696ce0322ba84fc2220399fa2fdb8614da2a94/proposals/portable-test-profile-and-plan-coverage/README.md#bpc-01--offer-an-optional-lifecycle-objectives-coverage-review)** (MINOR), P1.1. Offer optional approved-backlog coverage and deferral review.
- **[AVP-01](https://github.com/rstyczynski/RUPStrikesBack/blob/99696ce0322ba84fc2220399fa2fdb8614da2a94/proposals/portable-test-profile-and-plan-coverage/README.md#avp-01--offer-a-planning-example-for-architecture-validation-projects)** (MINOR), P1.1. Offer an optional architecture-validation planning example.
- **[NTS-01](https://github.com/rstyczynski/RUPStrikesBack/blob/99696ce0322ba84fc2220399fa2fdb8614da2a94/proposals/portable-test-profile-and-plan-coverage/README.md#nts-01--clarify-the-all-sprint-scope-of-native-technology-ownership)** (PATCH), P1.4. Remove schedule-specific wording from the existing all-sprint responsibility.
- **[NTT-01](https://github.com/rstyczynski/RUPStrikesBack/blob/99696ce0322ba84fc2220399fa2fdb8614da2a94/proposals/portable-test-profile-and-plan-coverage/README.md#ntt-01--offer-links-from-the-policy-to-requirements-and-architecture)** (MINOR), P1.4. Offer optional traceability from the policy to requirements and architecture.

## Follow-up decision list

### BASE-01 — Phase-based sprint IDs for Inception, Elaboration, and Construction

**Already shipped, approval pending.** Decide whether to retain the bundled phase IDs as shipped or revise their applicability. P0.phase uses `I.n` and `E.n`, reserves `C.n` for Construction and keeps numbers stable within each phase. It links the plan, board and evidence paths and preserves historical evidence content during path migration. The special deferred baseline, previous labels and migration history belong to the example project. [Bundled P0.phase](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p0phase-use-stable-phase-based-sprint-ids) · [Bundle introduction](https://github.com/rstyczynski/RUPStrikesBack/commit/95ba66641e30e636b4ec2d0901211a97892dd6cc)

**Dependencies and acceptance.** Sprint setup, plan, board, evidence and consumers of sprint identifiers need a consistent interpretation. Use [BASE-01](files/compatibility-cases.md#base-01) for cross-phase insertion and stable history. Retain as shipped for no bump. A clarification preserving shipped behavior is PATCH. New supported opt-in behavior is MINOR. A mandatory identifier change or migration that breaks supported numeric workflows is MAJOR. [ID-01](#id-01--resolve-sprint-id-and-evidence-path-precedence) addresses the current inconsistency separately.

### BASE-02 — Product Owner handover with Markdown walkthrough, PowerPoint deck, and decision record

**Already shipped, approval pending.** Decide whether to retain the bundled handover as shipped or revise the scope of its requirements. P9 pairs a live developer-led demonstration with one current Markdown walkthrough and PowerPoint deck, then records the demonstration and Product Owner decision. It also covers manual, evidence, reproducibility, quality and canonical Phase 5 continuation. It applies to executable and non-executable increments. [Bundled P9](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p9-demonstrate-each-sprint-increment-at-handover) · [Bundle handover overview](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/README.md#sprint-handover-and-product-owner-presentation)

**Dependencies and acceptance.** Use the accepted sprint outcome, reproducible evidence, the Documentor check, Phase 5 and Product Owner review. Apply [BASE-02](files/compatibility-cases.md#base-02) to both a runnable and a document-only increment. Retain as shipped for no bump. Clarify existing use under PATCH, or add a backward-compatible presentation or review option under MINOR. A revision that invalidates a supported handover path, required format or completion workflow is MAJOR. [HDO-01](#hdo-01--clarify-handover-and-canonical-close), [ID-01](#id-01--resolve-sprint-id-and-evidence-path-precedence) and [PRF-01](#prf-01--clarify-portable-guidance-and-local-preferences) are independently selectable.

### ID-01 — Resolve sprint ID and evidence path precedence

**Proposed PATCH** for compatibility-preserving guidance. P0.phase and P0.3 use phase IDs for plan and evidence. P8, P9 and the wrapper README give numeric-style evidence paths. The stock plan, sprint skill validation, and core management rules still refer to sequential numbering. The review round contract already shows a phase-based path. Document the path and label resolution for each existing convention, including how close, handover, audit, external review, and archive locate the same sprint. Keep existing links to history usable. New cross-method support for multiple identifier formats would be **MINOR**. Compulsory replacement of a supported format is **MAJOR**. This depends on the BASE-01 disposition and affects the path references in BASE-02 and AUD-01. Verify [ID-01](files/compatibility-cases.md#id-01). Decide the supported conventions, then accept, defer, or reject the clarification. [Bundled P0.3](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p03-place-project-artifacts-by-lifecycle-role) · [Sprint command validation](../../.claude/commands/sprint.md#validation) · [Archive command](../../.claude/commands/archive-sprint.md#step-1-read-current-state) · [Review file convention](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/bootstrap/.agents/skills/rup-external-review/references/round-contract.md#file-convention)

### HDO-01 — Clarify handover and canonical close

**Proposed PATCH** for reconciled routing guidance. P9 puts the managed demo decision before documentation approval and sprint closure, and applies to document-only increments. The direct sprint close procedure checks quality gates and proceeds to Done, while its evidence reference is geared to test runs. P9 also combines universal live-demo wording with an explicit managed-mode decision and leaves the YOLO path unclear. Specify the existing wrapper opt-in boundary, what `close` checks with the wrapper engaged, how review or experiment evidence substitutes for code gates where appropriate, and which unresolved mode rules need a maintainer decision. Adding a backward-compatible optional review path is **MINOR**. Imposing a new required acceptance gate on projects following a supported path is **MAJOR**. Depends on BASE-02 and the proportionate cycle. Verify [HDO-01](files/compatibility-cases.md#hdo-01). Decide the mode semantics before revising either procedure. [Bundled P9 decision and quality checks](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#check-quality-and-record-the-decision) · [Canonical close](../../.claude/commands/sprint.md#close) · [Canonical transitions](../../rules/generic/sprint_definition.md#status-transitions)

### CHD-01 — Clarify tracking for sprint-scoped child PBIs

**Proposed PATCH** if the maintainer confirms P6 is an existing narrow exception. P6 records child identifiers on the board, with their parent in the root backlog and plan. P0.4 and the progress and sprint skills say board rows are for assigned plan items. Clarify that child rows, if authorized by P6, inherit the parent's assignment and cite the active design record. Keep the four-column board and existing parent status rules. If supporting inherited assignment adds functionality, classify it **MINOR**. Invalidating existing valid board entries or imposing a migration is **MAJOR**. Depends on the P6 checkpoint, accepted parent assignment and P0.4 board boundary. Verify [CHD-01](files/compatibility-cases.md#chd-01). Decide whether P6 permits those rows or whether its tracking instruction should be revised. [Bundled P6](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p6-refine-prototype-work-into-hierarchical-sub-pbis) · [Progress adapter](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/bootstrap/.agents/skills/rup-progress/SKILL.md#mandatory-procedure)

### AUD-01 — Clarify increment audit applicability and ownership

**Proposed PATCH** for documentation that preserves existing controls. The P8 checklist names a full set of sprint and product artifacts, some of which do not yet exist during Sprint 0 or do not apply to a document-only review. P9 invokes the audit for handover revisions and distinguishes reused from newly executed evidence. Document how to record applicability and reuse while preserving material evidence and approval blockers. A new interchangeable audit format offered as an option is **MINOR**. Adding audit prerequisites that invalidate an existing supported workflow is **MAJOR**. Depends on P1 and P8, and on BASE-02 for handover increments. Verify [AUD-01](files/compatibility-cases.md#aud-01). Decide whether the current practice needs a shared clarification. [Bundled P8](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p8-reconcile-documentation-and-verify-before-each-commit) · [P9 quality checks](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#check-quality-and-record-the-decision)

### PRF-01 — Clarify portable guidance and local preferences

**Proposed PATCH** for a scope note that preserves behavior. The stock preference file describes owner-customized formats and tool choices, while P9 combines reusable reproducibility checks with product-specific examples and presentation constraints. Clarify which statements apply to the delivered product, which are example defaults, and how an explicit preference applies alongside mandatory artifact formats. Optional technology-neutral sample material is **MINOR** if it adds a supported option. A universal format or tool prerequisite that breaks a supported workflow is **MAJOR**. Depends on P7, the relevant P9 sections, and the maintainer's BASE-02 disposition. Verify [PRF-01](files/compatibility-cases.md#prf-01). Decide whether to retain the examples with a scope note or request a revision. [Bundled P7](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#p7-read-the-separate-product-owner-preferences-file) · [Bundled preferences](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/USER_PREFERENCES.md) · [P9 walkthrough](https://github.com/rstyczynski/RUPStrikesBack/blob/2.2.0/RUPStrikesBack.patch/RUP_patch.md#the-markdown-end-to-end-walkthrough)

## Provisional version and disposition

Registration and retention of shipped capabilities imply no version bump. If the maintainer selects only the compatibility-preserving clarifications above and the branch point stays unchanged, the provisional version is **2.2.1**. A selection with a MINOR addition, including any independently selected PR #1 MINOR item, implies **2.3.0**. A selection with a MAJOR contract change implies **3.0.0**. Calculate the highest impact across the full selected release diff at the approved branch point. The maintainer owns the item decisions, rationale, release selection, implementation, and publication.

## Maintainer decisions for 2.3.0

The maintainer approved the reviewed dispositions and amended BASE-02 on
2026-12-04. See the [2.3.0 release plan](../releases/2.3.0.md). The six
cross-referenced items retain their [PR #1 decisions](../portable-test-profile-and-plan-coverage/README.md#maintainer-decisions-for-230).

| ID | Decision | Rationale |
| --- | --- | --- |
| BASE-01 | Approved for retention | Keep shipped phase IDs for projects that use them and preserve the stock numeric convention. |
| BASE-02 | Approved with amendment | Require handover unless the accepted sprint description explicitly waives it. Make PowerPoint optional for document-only sprints. Preserve the live review, walkthrough and managed decision for required handovers. |
| ID-01 | Approved | Resolve evidence from the adopted convention and preserve links to history. |
| HDO-01 | Deferred | Defer broader mode and close redesign. Route the existing entry points through the approved BASE-02 requirement when P9 applies. |
| CHD-01 | Approved | Recognize the P6 exception under the scheduled parent with traceability to the accepted design. |
| AUD-01 | Approved | Make applicability and evidence reuse explicit while maintaining approval and evidence blockers. |
| PRF-01 | Approved | Scope domain examples, tool choices and preferences to the relevant project and delivered behavior. |

The following inventory capabilities were approved for retention within their
existing scope. Where an approved clarification touches them, use the release
decision above.

- **Adoption and lifecycle:** ADP-01, BST-01, BST-02, BST-03, BST-04, BST-05,
  LIF-01, LIF-02, LIF-03, TST-01, ART-01, BRD-01.
- **Requirements and design:** REQ-01, ARC-01, DOC-01, UCM-01, UCM-02,
  NAT-01, CHD-00, VAL-01.
- **Audit and handover:** AUD-00, HDO-02, HDO-03, HDO-04, HDO-05 (optional),
  HDO-06, HDO-07, HDO-08, HDO-09.
- **Owner preferences and adapters:** PREF-00, COD-01, COD-02, EXT-01,
  EXT-02, REL-01, REL-02.

LOC-01, LOC-02 and PREF-01 through PREF-08 remain local to the example
project or configurable by its owner. Retain the shared practices those
examples illustrate.
