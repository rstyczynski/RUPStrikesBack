# Upgrade an existing project to RUP Strikes Back 2.4.1

Run this prompt in Codex from the downstream project root. It works before the
project has the latest `rup-upgrade` skill. Use the published `2.4.1` tag
from `rstyczynski/RUPStrikesBack`. The methodology branch is `release/2.4.1`.

Bootstrap and skill sources now live under `bootstrap/`. The method's
`rules/generic/codex_adoption.md` carries the shared iteration rules. Your
local patch can continue to refine them. See the [release notes](proposals/releases/2.4.1.md).

```text
I am the downstream Product Owner. Upgrade this project to the published
RUP Strikes Back 2.4.1 release. Keep the work local and show me the diff.

Read this project's AGENTS.md and applicable local RUP policy. Inspect its
RUPStrikesBack gitlink, checked-out submodule, and installed .agents/skills/.
Verify refs/tags/2.4.1 in https://github.com/rstyczynski/RUPStrikesBack.git
and resolve it to an exact commit. Read UPGRADE.md and
bootstrap/project/.agents/skills/rup-upgrade/SKILL.md at that commit
without advancing this project's pin. If the tag is unavailable, report it.

Use the upgrade skill to review the pin, installed adapters and targeted
AGENTS.md routing together. Match the baseline of any copied adapter to the
actual source revision. In 2.2.0 and 2.3.0, stock adapter sources are under
RUPStrikesBack.patch/bootstrap/.agents/skills/ at their published tags.
Starting with 2.4.0, use bootstrap/project/.agents/skills/. Preview and resolve any
material conflict before changing the pin.

Preserve my local patch files, preferences, backlog, plan, progress board and
sprint history. Use the shared Codex adoption rules along with my explicit
local refinements. Carried-over stock setup instructions describe the old
layout. Preserve my local bootstrap copies and flag any local routing that
still points to those stock instructions. Do not rerun bootstrap or publish
changes. Ask for my decision on any material conflict or active sprint.

Verify the new pin, installed skill links, local policy routing and diff.
Report the old and new commits and any remaining decisions.
```

Once installed, invoke `$rup-upgrade` with the target version. Use
`$rup-register-patch` to propose project improvements to the shared method.
