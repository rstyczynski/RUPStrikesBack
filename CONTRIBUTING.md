# Propose and release changes to RUP Strikes Back

> Patch intake has moved to [release/2.4.1](https://github.com/rstyczynski/RUPStrikesBack/blob/release/2.4.1/CONTRIBUTING.md). Use that guide for new submissions and retargeting existing proposals.

## Register a patch from your project

Run this in Codex from the downstream project root after installing the 2.3.0
skills. For an older installation, see [UPGRADE.md](UPGRADE.md).

```text
Use $rup-register-patch to register the following RUP Strikes Back changes.
[List the files, diff, or patch sections to submit.]
Classify the proposal and keep it local for review.
```

## Choose the methodology branch

Start upstream work from the latest designated methodology branch in the [RUPStrikesBack repository](https://github.com/rstyczynski/RUPStrikesBack). The methodology branch for 2.3.0 is `release/2.3.0`. Verify the branch and its exact tip upstream. The methodology branch can carry unreleased work. The release tag identifies the published baseline, and the downstream pin identifies the revision the proposal came from.

When maintainers move to a successor branch, update this guide, the patch README, and the bootstrap entry points on the successor. Leave a link to the successor's guide on the previous branch so projects with older copies of the wrapper can find the current target.

A downstream project continues to run the method at its pinned submodule revision with its own local overrides. Use a separate checkout or worktree for upstream implementation. A contribution does not change the downstream method pin or authorize publication of downstream artifacts.

## 1. Receive and register the proposed files

Collect the proposed patch files or relevant diff. Assign a stable proposal ID and register them in `proposals/<id>/` in the upstream working copy. Preserve the submitted files under `files/` and use `README.md` in that directory for the proposal record. Record the source, originating method commit, intended behavior, and available evidence. Use a sanitized submission when the source is private, and include only material the contributor has approved for public sharing in the upstream record. Link the GitHub issue if one exists.

### Optional submission from a fork

After registration, a third-party contributor may keep the proposal local or submit a proposal-only PR. To submit, use a topic branch in your fork based on the designated upstream methodology branch. Commit only `proposals/<id>/` and open the PR from that fork branch against the designated methodology branch in `rstyczynski/RUPStrikesBack`. Review the PR diff for unrelated files and private material before opening it.

A maintainer may accept the PR to register the proposal upstream. Release scope, branch creation, implementation, and tagging require the maintainer approvals below. The proposal PR carries the proposed files and analysis as records for review. Changes to shared rules, skills, commands, or templates belong in the release implementation after approval.

## 2. Verify the release baseline

Verify the previous release tag and the exact commit it points to. Compare that commit with the proposed branch point and account for any unreleased changes already present. If an earlier release lacks a tag, have the maintainer confirm its version and exact commit. Create the baseline tag during approved release work, before creating the version branch. If there was no prior release, record that decision and agree on the initial version with the maintainer. Preserve existing published tags.

## 3. Analyze and classify the changes

Give each independently selectable change a stable ID in the proposal record. Record its effect, whether it belongs in the shared method, compatibility impact, dependencies, and a verifiable acceptance criterion. Keep project-specific changes in the downstream patch. Use the supported skill and command entry points, required workflows, and documented artifact formats as the shared method contract for [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

| Classification | Impact on the shared method |
| --- | --- |
| MAJOR | Breaks the documented contract, such as requiring existing projects to change a supported artifact format. |
| MINOR | Adds backward-compatible functionality or deprecates a supported part of the method. |
| PATCH | Corrects behavior while preserving the documented contract. |

## 4. Approve the scope and version

Present the proposed selection, dependencies, baseline and branch-point commits, and version to the RUPStrikesBack maintainer responsible for the release. Record the maintainer's decision for each change (`approved`, `deferred`, or `rejected`), with the approver, date, and rationale. Link approved shared work from [RSB_BACKLOG.md](RSB_BACKLOG.md) and add it to [RSB_PLAN.md](RSB_PLAN.md) when assigned to an iteration.

After selection, compute the version bump from the highest-impact change in the full planned release diff, including unreleased changes between the baseline and the branch point. Obtain the maintainer's approval for the final version and branch point before creating the version branch. Store the approved release plan in `proposals/releases/<version>.md` and link it to the relevant proposal records. If the selected scope or its compatibility impact changes, refresh the plan and obtain approval for the changed scope and version.

## 5. Create the version branch and implement

Create `release/<version>` from the approved methodology commit. Apply the approved changes to the shared rules, commands, or bootstrap package that own the behavior. Link commits or the pull request to the proposal change IDs and the release plan. Prepare release notes and any migration instructions, including how existing downstream overrides and installed skill copies should be handled.

## 6. Verify and tag the release

Review the full release diff against the previous release tag, or the agreed starting point for the first release. Check the acceptance criteria and applicable regressions, including the upgrade path for projects with an equivalent local override. Record the results and any pending checks in the release plan. Obtain the maintainer's release approval for the exact final commit, then create the annotated version tag there using the repository's tag naming convention. Record the tag and commit in the release plan and link them from the proposal records. Publish branches, tags, issues, or pull requests only with authorization for those actions.

When a downstream Product Owner requests adoption, review the release, update the project's submodule pin, and verify the workflow before removing superseded overrides. Review and refresh installed Codex skill adapters explicitly when they need changes. Updating the submodule does not refresh the copied adapters.
