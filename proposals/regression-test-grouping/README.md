# Audited regression groups and disjoint gate selections

## Source and intake

APEX CI/CD introduced the regression audit and P15 in commit
`41b4d587f3ff0fe34cc9a416ceeb09b35388b7c8`. Scope includes P15,
the validation-design adapter and test profile, and the Phase A/B grouping
demonstrated by two downstream manifest changes
(`2b4e0df786b49648d53d9af07ae6386a21dedcc2` and `dcdbf621`).
The originating method pin was
`a875404e4452f77d3c16e08e3e1ab8c0afe5be38`. The
[sanitized source summary](files/source-summary.md) records the adopted behavior.
The implementation is tracked in the [2.5.0 release plan](../releases/2.5.0.md).

The checked-out `oci_lab` patch and its Git history show no corresponding
policy or adapter. Its published repository has one branch, `main`, and
no PRs in the reviewed listing. The two upstream RUP proposal PRs
([#1](https://github.com/rstyczynski/RUPStrikesBack/pull/1) and
[#2](https://github.com/rstyczynski/RUPStrikesBack/pull/2)) cover test-profile
readiness and wrapper guidance, among other items, and carry no grouping
proposal. The existing generic rules at the originating pin and in 2.4.0
describe new-test manifests and full-suite or component regression without a
disjoint Phase A/B option. The Product Owner directed direct adoption from
APEX CI/CD if the upload was absent, so the candidate comes from that source.

The verified 2.4.0 tag points to
`f9edbf3e3b296e165f6cef7334cf54f4b1f0e22d`. The published methodology
branch `release/2.4.0` was at
`d1b5fcb961426bb02c595ac9d6877a4f6c316cb8` when reviewed. The sole
committed difference is the 2.4.0 publication record. A separate local draft
for 2.4.1 lists release-process and documentation fixes and preserves the
existing sprint workflow. Refresh the methodology tip and release baseline
when the maintainer selects the integration branch.

## Capability inventory

| ID | Source and disposition | Acceptance |
| --- | --- | --- |
| RTG-01 | P15 and validation-design adapter. Include an optional group audit for focused testing, with requirements, dependencies, cost, prerequisites, repeat triggers and freshness. APEX requires this audit for every code-bearing sprint. The shared candidate applies it when choosing focused or partitioned validation. | An accepted design explains the included and excluded groups, ties the choices to the sprint plan, and identifies the groups to rerun after an affected dependency changes. |
| RTG-02 | Downstream manifests and P15. Add an opt-in way to divide approved checks between Phase A and Phase B with exact selectors. Preserve the existing PLAN syntax, full-suite and component paths, ordered gates and timestamped logs. Depends on RTG-01 and an exact selection mechanism in the project toolchain. | Review a focused sprint with overlapping groups. The planned selectors run each approved check once, leave no gaps or empty required gates, and record each Phase B selector with its log. Review a stock sprint and a component-only sprint to confirm both still select their existing regression suites. |
| RTG-03 | APEX's runner changes, concrete component manifests, measurement scripts, fixtures and native qualification. Retain these in the downstream project. The upstream profile describes the selector contract and allows equivalent tooling. | The candidate requires no APEX commands, hosted environment, new runner flags or project-specific files. |

RTG-01 and RTG-02 together add backward-compatible behavior, classified
**MINOR**. An integration release with no other higher-impact changes would
be **2.5.0**. The local 2.4.1 patch-release plan has separate approved scope.

## Maintainer decision

The maintainer approved direct integration on 2026-12-04 for 2.5.0 from
`d1b5fcb961426bb02c595ac9d6877a4f6c316cb8`. RTG-01 and RTG-02 are
approved as optional, compatible extensions. RTG-03 stays project-local
because its implementation depends on the APEX runner and fixtures. Follow
the [release plan](../releases/2.5.0.md) for combined scope and verification.

## Verification

- Read-only runner listings confirmed complete coverage for two downstream
  components. One had 5 Phase A and 4 Phase B entries, and the other had
  4 Phase A and 3 Phase B entries. Both had zero overlap.
- The candidate was prepared against the verified 2.4.0 methodology tip.
  Patch applicability, whitespace, and added procedure links were checked.
- See the [release checks](../releases/2.5.0.md#candidate-verification)
  for stock and partitioned selection and upgrade reconciliation.
