# Make RUPStrikesBack.patch project-owned

Status: Approved for implementation

The maintainer requested that a published version carry at most a README in
`RUPStrikesBack.patch/`. The method owner can use a local patch to try changes.
Downstream projects can use their own patch to tailor the method and propose
improvements upstream. Each project owns the contents of its patch.

The published `2.3.0` tag and the source methodology branch
`release/2.3.0` both resolve to
`655776f7f3a265d9926b248ae5d2e4b6e5283be3`. This is the proposed branch
point. The baseline ships 27 files in the patch directory. Its documented
bootstrap copies the whole directory, and its upgrade guide loads an
adapter from inside it. The [2.3.0 release record](../releases/2.3.0.md)
and [wrapper capability inventory](../wrapper-capability-follow-up/inventory.md)
provide the starting point for tracing released behavior.

## Proposed changes

### POP-01 — Publish only the patch README

Keep `RUPStrikesBack.patch/README.md` in the release tree. Explain where to
create a project-owned patch, how to record project rules and preferences,
and how to submit a proposal with `rup-register-patch`. Remove the bundled
example preferences and project-specific policy from the distribution.
Before moving any currently bundled policy, trace it to the release decisions.
Give approved shared behavior a canonical home in the method and surface any
unresolved policy for a maintainer decision. Preserve the supported sprint IDs,
handover behavior and historical evidence conventions recorded for 2.3.0.

Acceptance requires the candidate Git tree to contain exactly one path under
`RUPStrikesBack.patch/`, the README. A fresh project receives no maintainer
preferences or tentative rules. Review the policy inventory against the release
decisions before removing the bundled policy.

### POP-02 — Bootstrap from the released method

Publish the reusable bootstrap prompt, templates and Codex adapters at
top-level `bootstrap/`. Install the generic project files and skills from the
exact pinned release. Allow bootstrap and Sprint 0 to work without a project
patch. Where a project already has a patch, continue to read its applicable
policy and preserve the files the project owns.

Acceptance requires a disposable fresh project to bootstrap from the candidate
revision, discover the installed skills and reach the Sprint 0 entry point.
Repeat the bootstrap with an existing project patch and verify its contents
and policy routing. Check the user documentation and agent instructions for
references to retired upstream paths. Historical references should point to the
version they describe.

### POP-03 — Upgrade projects with a 2.3.0 wrapper

Document how to use the target release's upgrade guide and adapter from the
new path. Compare each installed adapter against its actual source revision
and the target version. Preview changes when installed and upstream edits
overlap. Preserve local rules, preferences, workflow artifacts and history.
Refresh only the installed files and routing needed for the upgrade. The
project owner can decide whether to remove a superseded local bootstrap copy.

Acceptance requires an upgrade rehearsal from 2.3.0 with a customized wrapper,
a modified adapter and existing sprint records. Verify the target gitlink,
skill discovery, application of local policy and preservation of local edits.
Show how an unresolved adapter conflict is handled before changing the pin.

## Maintainer decision

The maintainer approved POP-01, POP-02 and POP-03 for 2.4.0 on 2026-12-04.
The scope reorganizes shared method material and preserves the released
workflows and project-owned overrides. The
[2.4.0 release plan](../releases/2.4.0.md) records the approved branch point
and verification.
