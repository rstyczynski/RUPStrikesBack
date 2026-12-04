# Upgrade an existing project to RUP Strikes Back 2.3.0

Run the prompt below in Codex from the root of the downstream project. It works before the project has the `rup-upgrade` skill. The source is the published `2.3.0` tag in `rstyczynski/RUPStrikesBack`, and the corresponding methodology branch is `release/2.3.0`. Wait for the tag to be published before adopting the release.

Version 2.3.0 updates the bundled wrapper and its Codex adapters. Review the
[release notes](proposals/releases/2.3.0.md) before reconciling local overrides.
The submodule pin and installed skill files are separate.

```text
I am the downstream Product Owner. Upgrade this project's RUP Strikes Back
installation to the published 2.3.0 release. Use the current directory as
the downstream project root. Keep the work local and show me the diff.

Read this project's AGENTS.md and applicable local RUP policy. Inspect its
RUPStrikesBack gitlink, checked-out submodule, and installed .agents/skills/.
Verify refs/tags/2.3.0 in https://github.com/rstyczynski/RUPStrikesBack.git
and resolve it to an exact commit. Read UPGRADE.md and
RUPStrikesBack.patch/bootstrap/.agents/skills/rup-upgrade/SKILL.md from
that exact commit and apply the skill. Read them from a separate checkout
or fetch the tag without advancing this project's pin during inspection.

Review the method and adapter changes before applying them. Reconcile the
pin, installed skills, and targeted AGENTS.md routing together. Refresh the
changed sprint, progress, external-review, manager wrap-up and registration
adapters from the pinned release. Reconcile the bundled P0 through P9 changes
with the local wrapper. Keep the existing sprint ID convention, evidence
paths, adopted local rules and historical records. If a local rule still
requires a PowerPoint deck for document-only work, obtain the Product Owner's
decision before changing that rule. Preserve local customizations, policies,
preferences, backlog, plan, and progress board.
If an active sprint or a material conflict requires my decision, report it
before changing the pin. If the release tag is unavailable, stop and report
it. Do not rerun bootstrap or publish changes.

Verify the new pin, installed skill links, and diff. Report the old and new
commits, checks performed, and any local decisions still needed.
```

Once installed, invoke the upgrade skill from the project root with `$rup-upgrade` and the target release version. Use `$rup-register-patch` with the proposed files or patch sections to start a separate upstream proposal.
