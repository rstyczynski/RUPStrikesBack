# RUP Strikes Back - backlog

RUP Strikes Back method is developed as piggy back on top on GitHub Tricks project. As it getting complex it must has own backlog and traceability boards.

## Backlog

### RSB-1. RUP Strikes Back method has own life-cycle tools

RUP Strikes Back method has own life-cycle tools:

* backlog: RSB_BACKLOG
* plan: RSB_PLAN
* progress board: RSB_PROGRESS_BOARD

### RSB-2. Agents are technology agnostic

RUP Strikes Back command and agents are universal working for all technologies. Specific technology used by a project is driven by best practices and rules collected in `rules/<technology>/` directory (e.g., `rules/github_actions/`, `rules/ansible/`).

### RSB-3. YOLO mode - agent process full life cycle in autonomous mode

YOLO means that agent process full life cycle in autonomous mode. Makes assumptions for weak problems. Tries not to disturb human if not really needed. YOLO is a parameter of `rup-manager` command and by default is enabled for this command. `agent-*` specific commands have YOLO by default disabled and may be enable by a command from `rup-manager` invocation. Operator may of course invoke agent with YOLO argument. Work in YOLO m ode is manifested by visible ASCII graphics presented at start of each agent.

### RSB-4. progress directory contains sprint subdirectories that collects sprint related file together

Goal is to eliminate accumulation of files in progress directory. Having specific files in own sprint directory will distribute abd better organize files.

### RSB-5. progress directory contains backlog subdirectory that has symbolic links to sprint documents

progress/backlogs directory has backlog id subdirectory with symbolic links to documents in various progress/sprint directories

### RSB-6. rules directory has subdirectories to keep generic and technology specific rules

Rules directory has subdirectories to keep generic and technology specific rules:

* `rules/generic/` - RUP Strikes Back universal rules that apply to any tech stack (GENERAL_RULES, GIT_RULES, PRODUCT_OWNER_GUIDE)
* `rules/github_actions/` - GitHub Actions specific rules (GitHub_DEV_RULES)
* `rules/ansible/` - Ansible specific rules (future)
* `rules/images/` - Shared visual assets

Each technology subdirectory contains rules specific to that technology, while generic rules establish the foundation for all projects.

### RSB-7. Remove v99 tag from names in rules directory

Rules in rules directory are tracked by github and does not need _v99 tags in the name. Existing tags must be removed.

---

## Version 2.0 - Sprint and Backlog Management

### RSB-8. Sprint management command

Sprint management command `/sprint` allows creating, starting, closing and checking status of sprints. Sprints are defined in `PLAN.md` with structured format including status, mode, test and regression requirements.

Test: `/sprint create`, `/sprint start`, `/sprint status`, `/sprint close` commands work as specified.

### RSB-9. Backlog management command

Backlog management command `/backlog` allows adding, listing and prioritizing backlog items. Items follow a constrained format: title (max 80 chars), description (2-4 sentences), and single-line test criterion.

Test: `/backlog add`, `/backlog list`, `/backlog prioritize` commands work as specified.

### RSB-10. Bug management with fold-in/promote policy

Bug management command `/bug` handles bugs discovered during sprints. Default policy is fold-in (fix as part of current item) unless bug expands scope, is cross-cutting, or must be deferred - then it promotes to a new backlog item.

Test: `/bug report`, `/bug triage`, `/bug list` commands work and follow bug policy.

### RSB-11. Sprint archiving

Archive sprint command `/archive-sprint` moves completed sprint artifacts to `docs/archive/` directory while maintaining backlog symbolic links for traceability.

Test: Completed sprints are archived with proper symlink preservation.

### RSB-12. Testing rules and procedures documentation

Generic rules directory contains comprehensive testing documentation: testing strategy template, test procedures, test failure classification, and test migration guidelines.

Test: All testing documents exist in `rules/generic/` and are referenced by agents.

### RSB-13. AGENTS.md documents all management commands

AGENTS.md must document all available commands including Version 2.0 management commands: `/backlog`, `/sprint`, `/bug`, and `/archive-sprint`.

Test: AGENTS.md lists all commands with usage examples.

### RSB-14. HUMANS.md documents all management commands

HUMANS.md (Product Owner guide) must document Version 2.0 management commands and updated sprint fields (Test, Regression) to keep it synchronized with AGENTS.md.

Test: HUMANS.md lists all management commands and sprint configuration options.

### RSB-15. docs/README.adoc reflects Version 2.0

Main methodology documentation (docs/README.adoc) must be updated with Version 2.0 references, management commands, and sprint configuration fields (Test, Regression).

Test: README.adoc Quick Start references 2.0, includes management commands, and documents sprint fields.


## Version 2.3.0 - Wrapper compatibility and handover

### RSB-16. Align sprint handover with the accepted plan

Require a live handover by default and honor an explicit waiver in the
accepted sprint description. A document-only sprint can use the Markdown
walkthrough and handover record without a PowerPoint deck. Keep the existing
managed approval, quality and closure procedures.

Test: Apply the documented rules to an executable sprint, a document-only sprint and an explicitly waived sprint.

### RSB-17. Clarify wrapper planning, identity and evidence rules

Tie quality readiness and plan refinement to accepted iterations. Add the
optional Lifecycle Objectives coverage review. Clarify evidence resolution,
child-PBI tracking, audit applicability and local preferences.

Test: Apply the acceptance criteria linked from the [2.3.0 release plan](proposals/releases/2.3.0.md).

## Version 2.4.0 - Project-owned patches

### RSB-18. Make RUPStrikesBack.patch project-owned

Keep only a usage README in the published patch directory. Ship shared
adoption knowledge with the method and keep existing projects' local
policies, preferences and sprint records through upgrades.

Test: Bootstrap a clean project and rehearse an upgrade with local customizations using a candidate whose patch directory contains only the README.

## Version 2.5.0

### RSB-19. Execute sprints with the custom Codex CLI

Project operators can run and resume an approved sprint with the custom
Codex CLI. The runner uses the project's workflow and preserves the chat and
attempt logs so operators can recover interrupted work.

Test: Verify project selection, completion detection, same-chat recovery and approval checkpoints without starting a live sprint.

### RSB-20. Group regression checks by approved coverage

A sprint can audit affected regression groups and divide approved coverage
between its new-code and regression gates. Disjoint selections avoid running
the same checks twice while preserving required coverage and gate evidence.

Test: Verify complete, disjoint selections against the accepted scope and confirm that existing full-suite and component selections still work.

## Version 2.5.1

### RSB-21. Make legacy patch cleanup explicit during an upgrade

Preserve the installed project's legacy directory by default. When its owner
requests cleanup, integrate active policy and preferences, update live
references and retire legacy copies after verification.

Test: Rehearse a default upgrade and an opted-in cleanup, including same-pin cleanup and a verification failure that retains the originals.

## Version 2.5.2

### RSB-22. Start and run YOLO sprints unattended

The unattended sprint entry point rejects managed sprints before execution.
Selecting a planned YOLO sprint authorizes activation and execution when
the project has no active sprint. Apply the project's required gates and
closure procedure.

Test: Verify early managed rejection and a single-invocation YOLO launch, including when continuing a saved run.

## Version 2.6.0

### RSB-23. Configure the sprint finalizer timeout

Operators can choose the number of seconds allowed for each Codex attempt
when starting or resuming a sprint. The default remains 86,400 seconds.

Test: Verify that the default and an explicit timeout reach the broker client on each attempt and that invalid values are rejected before launch.

### RSB-24. Explain the delivered implementation

Maintainers need to trace a code-bearing item from its accepted design through the actual modules and interfaces to the observed result. The implementation record should explain significant configuration and failure behavior at a level appropriate to the change.

Test: Follow the Constructor instructions for a configurable component and verify that the implementation summary identifies its entry point, configuration contract, failure path and supporting evidence.

## Version 2.6.1

### RSB-25. Restore the original unattended launcher approval settings

Restore the APEX CI/CD approval settings for unattended sprint runs. The shared
launcher should pass the same interactive and approval flags as the source
launcher. See the [proposal](proposals/sprint-finalize-apex-approvals/README.md).

Test: Compare the flags against the source commit and capture the broker arguments in the existing launcher regression suite.

## Version 2.7.0

### RSB-26. Configure YOLO speed and elapsed time

Make YOLO speed visible in new sprint configuration. Default to NORMAL
with unit tests and reserve regression for DETAILED. Allow a per-invocation
time limit with resumable interruption. See the
[proposal](proposals/yolo-speed-and-time-limit/README.md).

Test: Verify profile defaults, recorded coverage compatibility, deadline
propagation, retry bounds, and resumable expiry.

## Version 2.7.1

### RSB-27. Use phase-based sprint IDs in new bootstrap plans

New bootstrap plans use stable IDs within each RUP phase. The bootstrap
prompt reports the sprint ID from the installed plan. See the
[proposal](proposals/bootstrap-sprint-ids/README.md).

Test: Verify that the new plan preselects I.0, preserves all template backlog assignments, and leaves existing project IDs intact during upgrade.
