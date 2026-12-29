# Upgrade an existing project to RUP Strikes Back 2.7.1

Run this prompt in Codex from the downstream project root. It works before the
project has the latest `rup-upgrade` skill. Use the published `2.7.1` tag
from `rstyczynski/RUPStrikesBack`. The methodology branch is `release/2.7.1`.

Bootstrap and skill sources now live under `bootstrap/`. The method's
`rules/generic/codex_adoption.md` carries the shared iteration rules. Your
local policy can continue to refine them. The published tag pins the method
revision. The [upgrade skill](bootstrap/project/.agents/skills/rup-upgrade/SKILL.md)
details both paths. During adoption, review local manager or sprint
configuration overrides for duplicate speed and timeout rules. Existing
sprints keep explicit Test and Regression commitments. New YOLO sprints
record Speed and use the new defaults in the
[sprint definition](rules/generic/sprint_definition.md#yolo-speed-and-time-limit).
The 2.7.1 template uses phase-based IDs for new plans. Keep the sprint IDs
and evidence paths in your existing plan, including numeric plans and local
phase-ID conventions. If your local bootstrap template already uses phase
IDs, compare it with the new stock template before retiring equivalent
overrides. See the [release notes](proposals/releases/2.7.1.md).

If the project has its own sprint launcher, compare its approval flags with
the 2.7.1 [shared launcher](docs/codex-sprint-runner.md) before switching
entry points. Reconcile any project-specific approval choices with the owner.

```text
I am the downstream Product Owner. Upgrade this project to the published
RUP Strikes Back 2.7.1 release. Keep the work local and show me the diff.

Read this project's AGENTS.md and applicable local RUP policy. Inspect its
RUPStrikesBack gitlink, checked-out submodule, and installed .agents/skills/.
Verify refs/tags/2.7.1 in https://github.com/rstyczynski/RUPStrikesBack.git
and resolve it to an exact commit. Read UPGRADE.md and
bootstrap/project/.agents/skills/rup-upgrade/SKILL.md at that commit
without advancing this project's pin. If the tag is unavailable, report it.

Use the upgrade skill to review the pin, installed adapters and targeted
AGENTS.md routing together. Match the baseline of any copied adapter to the
actual source revision. In 2.2.0 and 2.3.0, stock adapter sources are under
RUPStrikesBack.patch/bootstrap/.agents/skills/ at their published tags.
For 2.4.0 through 2.7.1 use bootstrap/project/.agents/skills/. Preview and
resolve any material conflict before changing the pin.

Preserve my local policy, preferences, bootstrap copies, backlog, plan,
progress board and sprint history. Use the pinned shared rules with my local
refinements. Leave RUPStrikesBack.patch/ in place unless I explicitly
request legacy patch cleanup. Do not rerun bootstrap or publish changes.
Report the old and new pins, scoped diff and verification.
```

## Optional legacy patch cleanup

To migrate the legacy directory during an upgrade, add this sentence to the
request. The same opt-in works when the project already uses the target tag.

```text
Also integrate my legacy patch directory and remove its verified retired copies.
```

With that request, inventory all entries in `RUPStrikesBack.patch/`. Integrate
active policy and preferences into root `RUP_patch.md` and
`USER_PREFERENCES.md`, preserve valuable local content, and update live
references. Verify the migrated workflow with the old files unavailable in a
test copy. Clear the legacy directory only after verification, and preserve
the originals if conflicts or failed checks prevent cleanup.

For projects already grouping regression checks, compare the local policy and
copied adapters with the
[shared test procedures](rules/generic/test_procedures.md#optional-audit-and-partition-validation-groups).
Refresh the stock design and quality adapters from the target revision.
Reconcile customized adapters against the installed baseline and keep the
project's selectors, manifests, test profile and any stricter local
requirements. For an accepted partition, verify its exact Phase A and B
selections against the approved coverage before retiring redundant guidance.

Once installed, invoke `$rup-upgrade` with the target version. Use
`$rup-register-patch` to propose project improvements to the shared method.
