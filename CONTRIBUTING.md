# Propose and release changes to RUP Strikes Back

Proposal intake moved to [release/2.7.1](https://github.com/rstyczynski/RUPStrikesBack/blob/release/2.7.1/CONTRIBUTING.md). Use that branch's contribution guide for new proposals.

Fix shared-method bugs in this upstream repository and include the fix in a
new versioned release. Downstream projects adopt the released version through
the [upgrade guide](UPGRADE.md).

## Register a patch from your project

Run this in Codex from the downstream project root after installing the 2.7.0
skills. For an older installation, see [UPGRADE.md](UPGRADE.md).

```text
Use $rup-register-patch to register the following RUP Strikes Back changes.
[List the files, diff, or patch sections to submit.]
Classify the proposal and keep it local for review.
```

## Choose the methodology branch

Use the active methodology branch in the [RUPStrikesBack repository](https://github.com/rstyczynski/RUPStrikesBack) for upstream work and proposal intake. The current intake branch is [`release/2.7.1`](https://github.com/rstyczynski/RUPStrikesBack/tree/release/2.7.1). If you reached this guide from an older tag or an installed skill, check the [latest published release](https://github.com/rstyczynski/RUPStrikesBack/releases/latest) and follow any successor named in the contribution guide on the release branch. Verify the active branch and its exact tip upstream before preparing or reviewing a PR.

The methodology branch can carry unreleased work. The published tag identifies the exact release baseline, and the downstream pin identifies the revision the proposal came from. The default branch, `main`, is the public landing branch. Its release-facing documentation is synchronized at publication.

A downstream project continues to run the method at its pinned submodule revision with its own local overrides. Use a separate checkout or worktree for upstream implementation. A contribution does not change the downstream method pin or authorize publication of downstream artifacts.

## 1. Receive and register the proposed files

Collect the proposed patch files or relevant diff. Assign a stable proposal ID and register them in `proposals/<id>/` in the upstream working copy. Preserve the submitted files under `files/` and use `README.md` in that directory for the proposal record. Record the source, originating method commit, intended behavior, and available evidence. Use a sanitized submission when the source is private, and include only material the contributor has approved for public sharing in the upstream record. Link the GitHub issue if one exists.

### Optional submission from a fork

After registration, a third-party contributor may keep the proposal local or submit a proposal-only PR. To submit, use a topic branch in your fork based on the designated upstream methodology branch. Commit only `proposals/<id>/` and open the PR from that fork branch against the designated methodology branch in `rstyczynski/RUPStrikesBack`. Review the PR diff for unrelated files and private material before opening it.

A maintainer may accept the PR to register the proposal upstream. Release scope, branch creation, implementation, and tagging require the maintainer approvals below. The proposal PR carries the proposed files and analysis as records for review. Changes to shared rules, skills, commands, or templates belong in the release implementation after approval.

### Review incoming proposals

Inventory each submitted capability before comparing versions. Give it a stable ID and cite its source file or section. Compare against both the originating method commit and the active branch. Preserve IDs and links across follow-ups. Keep overlaps, project-local changes, and already-shipped capabilities visible in the decision list. If behavior has shipped without recorded item-level approval, mark it **already shipped, approval pending** and ask the maintainer whether to retain or revise it.

For each PR, record the base branch and commit, head commit, and full changed-file list. Check that the diff contains only the proposal directory. If the PR targets a superseded branch, coordinate retargeting with the maintainer or contributor. Check the full diff on the active branch again and refresh affected approvals. Use a replacement proposal-only PR linked to the original if changing the base brings unrelated files into the diff. If a proposal is already recorded on the active branch, link the existing record and carry forward any pending decisions.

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

Point this guide and the maintained patch and bootstrap entry points at the successor intake branch. Use the candidate's version tag in bootstrap and upgrade links that select a released revision.

## 6. Verify and approve the release candidate

Review the full release diff against the previous release tag, or the agreed starting point for the first release. Check the acceptance criteria and applicable regressions, including the upgrade path for projects with an equivalent local override. Keep the README title version-free. Put the full version in the release notes link and version-specific installation or upgrade instructions. Rebuild the Markdown and HTML from the AsciiDoc source and check all three README formats. Record the results and any pending checks in the release plan. Obtain the maintainer's release approval for the exact final commit.

## 7. Publish the release and switch intake

1. Publish the approved version branch and create and publish the annotated version tag at the approved commit. Verify that the remote tag resolves to that commit.
2. Synchronize `main` through a reviewed merge from the tagged revision. Before merging, inspect changes unique to `main` and resolve conflicts explicitly. Keep the release-facing README, release notes, bootstrap, and upgrade guidance on `main` aligned with the tag. If any resolution is needed in the released method itself, take it through candidate review and release approval.
3. Switch intake to the published methodology branch. Leave a link to its contribution guide on the previous methodology branch. List the open proposal PRs targeting the previous branch and record whether each will be retargeted, replaced, or linked to an existing record. Keep their review history and decision IDs.
4. Publish the GitHub release for the verified tag. Check the release page, default-branch README in each format, tag-pinned installation links, and intake links from both current and previous branches. Record the tag and commit, the `main` merge commit, the release URL, the intake branch, and remaining follow-ups in the release plan. If the tag or release is already public and any follow-up is pending, resume the missing steps and preserve the published tag.

Obtain authorization before publishing branches, tags, pull requests, or the GitHub release.

When a downstream Product Owner requests adoption, review the release, update the project's submodule pin, and verify the workflow before removing superseded overrides. Review and refresh installed Codex skill adapters explicitly when they need changes. Updating the submodule does not refresh the copied adapters.
