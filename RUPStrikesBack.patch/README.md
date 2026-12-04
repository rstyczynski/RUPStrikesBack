# RUP Strikes Back Local Patch

This directory is the project-local adoption layer for the `RUPStrikesBack`
Git submodule. The submodule remains the source for the generic delivery
method; this package supplies the local policy and bootstrap materials.

## Bootstrap the method

For a new project without this wrapper, use the master bootstrap prompt in
the method repository's root README on branch `feature/version-2.1-patch-bootstrap`. It installs the submodule
and copies this bundled wrapper from the same pinned method revision.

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
2. Adds (or inspects) the `RUPStrikesBack` submodule on
   `feature/version-2.1-patch-bootstrap`, without updating its
   pinned revision.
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

If a local patch would help other projects, use [the upstream contribution
guide](https://github.com/rstyczynski/RUPStrikesBack/blob/feature/version-2.1-patch-bootstrap/CONTRIBUTING.md)
to register it for analysis and release selection. In Codex, ask
`rup-strikes-back` to prepare an upstream proposal and identify the patch
files or local section you want to share.

### Existing project proposal intake prompt

Run this in Codex from the root of the downstream project that uses
RUPStrikesBack. The prompt refreshes that project's installed `rup-strikes-back`
and `rup-backlog` skills under `.agents/skills/` and leaves its `BACKLOG.md`
untouched. It registers the proposal in a separate local checkout of the
RUPStrikesBack methodology repository. You can stop after local registration
or submit a proposal-only PR from a fork. Replace the bracketed line with
the proposed files, diff, or patch sections.

```text
Use the current directory as the root of the downstream project. Refresh its
installed RUP Codex skills and prepare a local upstream proposal. Leave the
downstream BACKLOG.md untouched. Keep release work behind RUPStrikesBack
maintainer approval.

Proposed inputs
[List the patch files, diff, or local patch sections to submit.]

1. Read the project's AGENTS.md and local RUP policy. Record the current
   RUPStrikesBack submodule pin and inspect the installed skills. Read the
   contribution guide and follow any successor branch named there.
   https://github.com/rstyczynski/RUPStrikesBack/blob/feature/version-2.1-patch-bootstrap/CONTRIBUTING.md

2. Verify the designated upstream branch and its exact tip. From its bootstrap
   package, refresh the installed rup-strikes-back and rup-backlog skills under
   the downstream project's .agents/skills/ and the contribution routing in
   its AGENTS.md. Keep the existing submodule pin, sprint state, local policies,
   and project edits. Flag any incompatibility with the pin or local
   customizations that needs my decision.

3. Use a separate local checkout of the upstream methodology branch. Collect
   the proposed inputs and give the submission a stable ID. Register the
   shareable files under proposals/<id>/files/ and record their source, the
   originating method commit, intended behavior, and evidence in
   proposals/<id>/README.md. Use a sanitized copy for private material.

4. Verify the previous release tag and commit, and inspect any unreleased
   changes already on the methodology branch. Give each selectable change an
   ID, a MAJOR, MINOR, or PATCH classification with rationale, its dependencies,
   and an acceptance criterion. Identify project-specific changes. Recommend a
   selection and provisional version based on the full planned release diff.
   If the baseline tag or commit is unclear, record what the maintainer needs
   to confirm.

5. Verify the refreshed skills and report the proposal path, classified
   changes, recommended selection, baseline, proposed branch point and version.
   Leave the proposal local and pending by default. If I explicitly request
   submission, use a topic branch in my fork based on the designated
   methodology branch. Commit and push only proposals/<id>/ there and open a
   proposal-only PR against the designated methodology branch in
   rstyczynski/RUPStrikesBack.

6. Stop after local registration and analysis or after the optional PR is
   opened. Leave selection, release branching, implementation, and tagging to
   the maintainer workflow in CONTRIBUTING.md.
```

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

The mandatory procedure is [P9. Demonstrate each sprint increment at
handover](RUP_patch.md#p9-demonstrate-each-sprint-increment-at-handover). It
covers preparation, a live demonstration, documentation quality review,
Product Owner feedback and the explicit decision preceding sprint closure.
It runs through the `rup-strikes-back` workflow; it is not a separate skill.

Each sprint delivers one current pair in `progress/sprint_N/`:
`sprint_N_increment_demo.pptx` and `sprint_N_increment_demo.md`. The Markdown
is the step-by-step end-to-end walkthrough with real prerequisites, copyable
commands or GUI actions, expected results and matching slide references. The
PPTX starts with an agenda, goals and architecture, uses section dividers,
shows the same journey, explains measurements and failures, enumerates
completed/unfinished PBIs, and ends with conclusions and next decisions.
The sprint user manual and handover record link to that pair. Logs and
captures belong in the sprint's `tests/` directory as supporting evidence.

For example, ask: "Prepare the Sprint 2 Product Owner handover using P9.
Verify the presentation pair and rehearse its complete user journey. Record
remaining limitations and prepare it for my review." Preparation or passing
tests does not record Product Owner acceptance; the live review and decision
must be captured before the normal sprint-close procedure proceeds.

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
