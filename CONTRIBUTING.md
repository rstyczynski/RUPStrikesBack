# Contribute a downstream patch to RUP Strikes Back

## Choose the methodology branch

Base upstream work on the latest active methodology branch in the [RUPStrikesBack repository](https://github.com/rstyczynski/RUPStrikesBack). The current target is `feature/version-2.1-patch-bootstrap`. Use the branch the method maintainers designate if they supersede it or select another target for the proposal. Verify the target and its current tip upstream before preparing a change. GitHub's default branch, recent demo branches, and a downstream project's pinned revision do not determine the target.

When maintainers move to a successor branch, update this guide, the patch README, and the bootstrap entry points on the successor. Leave a link to the successor's guide on the previous branch so projects with older copies of the wrapper can find the current target.

A downstream project continues to run the method at its pinned submodule revision with its own local overrides. Use a separate checkout or worktree for upstream implementation. A contribution does not change the downstream method pin or authorize publication of downstream artifacts.

## Submit and decide

1. **Open an upstream issue.** Describe the method problem, the current and proposed behavior, and why the change would help other projects. Include the originating project's pinned RUPStrikesBack commit and the relevant patch section or shareable diff. Add a minimal example, available validation, and any compatibility impact. Include only material approved for public sharing. A sanitized example is sufficient when the originating repository is private.
2. **Triage the proposal.** The RUPStrikesBack Product Owner or maintainer records the disposition and rationale in the issue. A project-specific change stays in the local patch. For accepted shared work, record a linked item in [RSB_BACKLOG.md](RSB_BACKLOG.md) with an acceptance criterion, and confirm the target branch in the issue. If the work needs an iteration, plan it in [RSB_PLAN.md](RSB_PLAN.md).

## Integrate and verify

3. **Prepare an upstream pull request.** Start from the confirmed methodology branch. Implement the reusable behavior in the shared rule, command, or bootstrap package that owns it. Link the issue and RSB backlog item. Include validation for the changed behavior and check the upgrade path for projects that already carry an equivalent override. Record what you ran, the result, and any checks still pending. A maintainer reviews the result against the acceptance criterion before merge.
4. **Record the result and adopt it downstream.** Record the merged commit and any migration steps in the issue. When the downstream Product Owner requests a method update, review the changes, update the pin, and check the project workflow before removing any superseded override. If installed Codex skill adapters need the change, review and refresh those copies explicitly. Updating the submodule does not refresh the copied adapters.
