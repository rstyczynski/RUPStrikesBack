# RUP Strikes Back Bootstrap Prompt

Open the target project directory and give the following prompt to Codex or
Claude Code. Add any local-only or publication instructions to the request.

```text
Set up RUP Strikes Back in the current directory as this project's controlled
development method. If needed, initialize Git with main as its default branch.

If a method submodule already exists, preserve its recorded pin and inspect
its configured branch. For a version change, use the target release's
UPGRADE.md with explicit Product Owner authorization. If a preserved pin
predates 2.4.0, use that revision's bootstrap instructions for its layout.

If the method submodule is absent, verify the published 2.7.0 tag in
https://github.com/rstyczynski/RUPStrikesBack.git and resolve it to an exact
commit. If the tag is unavailable, stop and report it. Add the RUPStrikesBack
Git submodule tracking release/2.7.0 and pin it to that commit.

Read the pinned method's rules/generic/codex_adoption.md and inspect any
existing project policy in the root RUP_patch.md or in RUPStrikesBack.patch/.
Install the contents of the pinned RUPStrikesBack/bootstrap/project/ directory
into the project root, including hidden directories such as .agents/.
Review file conflicts before applying the overlay. If an existing project
file would be overwritten, report the conflict for Product Owner direction.
Retain existing local policy and preferences. A fresh project can use the
method directly and add root RUP_patch.md and USER_PREFERENCES.md when it has
local rules or preferences to record. Use the upgrade procedure to integrate
an existing legacy patch directory when its owner requests cleanup.

Honor the Product Owner's publication instructions. For local-only bootstrap,
preserve any existing origin URL without using it. For bootstrap with
publication, preserve any existing origin, or create a private GitHub.com
repository named after the project directory if origin is absent.
Stage only the method and generic bootstrap files and create one semantic
baseline commit. Push the current branch without force only in the
publication flow. Report any authentication or remote failure.

Report the files created or preserved and the Git status. Read the resulting
project PLAN.md and report the sprint with Status: Progress using its recorded
ID. Wait for product intent and an explicit request to run that sprint before
starting the manager or producing product requirements, design or a board.
The portfolio and test profile are templates to tailor through the first
iterations, including the actual quality commands when applicable.
```
