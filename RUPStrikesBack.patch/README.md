# RUP Strikes Back Local Patch

This directory is the project-local adoption layer for the `RUPStrikesBack`
Git submodule. The submodule remains the source for the generic delivery
method; this package supplies the local policy and bootstrap materials.

## Bootstrap the method

For a new project without this wrapper, use the master bootstrap prompt in
the method repository's root README on branch `release/2.3.0`. It pins the
submodule to the `2.3.0` release tag and copies this bundled wrapper from
that revision. For an existing installation, use the [upgrade guide](https://github.com/rstyczynski/RUPStrikesBack/blob/release/2.3.0/UPGRADE.md).

When this wrapper is already installed, ask Codex from the project root to
read and execute `RUPStrikesBack.patch/BOOTSTRAP_PROMPT.md`.

```md
bootstrap

@RUPStrikesBack.patch/BOOTSTRAP_PROMPT.md

Read and execute this bootstrap prompt.
```

The bootstrap flow:

1. Confirms that the project is a Git repository and preserves an existing
   `origin` remote.
2. Adds the `RUPStrikesBack` submodule at the `2.3.0` release or inspects
   the existing submodule without advancing its pin.
3. Copies the bundled wrapper from the pinned submodule if absent, then
   overlays the contents of `RUPStrikesBack.patch/bootstrap/` onto the
   project root, including `.agents/`, while retaining this local patch
   directory and its operator prompt.
4. Stops if a non-bootstrap project artifact would be overwritten, so the
   Product Owner can decide how to handle the conflict.
5. Commits only the method, local wrapper, and generic bootstrap artifacts.
   A local-only instruction skips remote repository creation and all pushes;
   otherwise it pushes the current branch to `origin` without force.

Bootstrap establishes a generic portfolio only. It does not define a product
or execute a sprint. It preselects Sprint 0 with `Status: Progress`, ready for
an explicit Product Owner request.

## Propose a local improvement upstream

Run this in Codex from the root of the downstream project after installing
the 2.3.0 skills. The skill leaves the project's backlog and method pin
unchanged. It registers the proposal in a separate method checkout.
Submission through a proposal-only fork PR is optional.

```text
Use $rup-register-patch to register the following RUP Strikes Back changes.
[List the files, diff, or patch sections to submit.]
Classify the proposal and keep it local for review.
```

The [contribution guide](https://github.com/rstyczynski/RUPStrikesBack/blob/release/2.3.0/CONTRIBUTING.md)
describes the optional submission and maintainer approval workflow.

## Start Sprint 0

Sprint 0 is already marked `Status: Progress` by the bootstrap plan. Ask
Codex explicitly to start Sprint 0 with the `rup-strikes-back` skill,
and supply the initial product intent. Include the intended users, their
problem, desired outcome, and important constraints.

Example:

```text
Start Sprint 0 in managed mode using the rup-strikes-back skill.
Product intent: [Describe the product, intended users, problem to solve,
desired outcome, and important constraints.]
```

Sprint 0 runs in managed mode by default. Codex will seek Product Owner
approval for the product vision (`README.md`) and then for the initial roadmap
and next-sprint proposal. The generic Sprint 0 backlog contains PBI-001
(product vision) and PBI-002 (initial project plan); the Product Owner may
refine that work based on the supplied intent.

## Sprint handover and Product Owner presentation

[P9](RUP_patch.md#p9-demonstrate-each-sprint-increment-at-handover) requires a
live handover for each sprint unless the Product Owner explicitly waives it
in the accepted sprint description in `PLAN.md`. Reference any waiver in
wrap-up and continue with the applicable quality and closure procedures.

For a required handover, review the actual increment together and keep the
Markdown walkthrough and handover record in the sprint evidence directory
resolved under [P0.3](RUP_patch.md#p03-place-project-artifacts-by-lifecycle-role).
A document-only sprint can use the delivered document and walkthrough on
their own. PowerPoint is optional for these sprints. For other required
handovers, keep a matching PowerPoint deck with the walkthrough. When a deck
is provided, align its slides with the walkthrough and verify it before the
meeting.

The handover record captures observed results, limitations, feedback and, in
managed mode, the Product Owner's explicit handover decision. A blocked live
review leaves the required handover pending.

## User preferences

The Product Owner can make a durable writing or presentation preference part
of this project's method. Preferences live in the separate, ordinary Markdown
file [`USER_PREFERENCES.md`](USER_PREFERENCES.md). Open that file to see or
edit them. Ask Codex to record a new preference there in your own words and,
if useful, say which artifacts it applies to. Codex should show the file
change for review and apply it to new or revised project artifacts. A later
explicit preference can amend an earlier one.

For example, you can say: “Add to `RUPStrikesBack.patch/USER_PREFERENCES.md`:
use paragraphs with clear headings in Markdown documents; avoid Markdown
tables in narrative reports.” The local [RUP patch](RUP_patch.md#p7-read-the-separate-product-owner-preferences-file)
requires agents to read this file during sprint work. The canonical
four-column progress board remains a table unless you explicitly request a
separate change to that method format.
