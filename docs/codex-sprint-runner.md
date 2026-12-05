# Run a sprint with the custom Codex CLI

Install [codex-cli](https://github.com/rstyczynski/codex-cli) and put the
`codex-cli` executable on `PATH`. Use Bash and run from the project root,
which must contain `AGENTS.md` and `PLAN.md`. The project must pin a method
revision that contains the launcher.

```bash
bash RUPStrikesBack/bin/sprint-finalize.sh --help
bash RUPStrikesBack/bin/sprint-finalize.sh --sprint E.17
```

Replace `E.17` with the planned or active YOLO sprint ID. In the method checkout, use
`bin/sprint-finalize.sh` as the script path. To target a project from another
directory, pass `--project-dir DIR` with its project root. Repeat
`--extra-prompt TEXT` to append sprint-specific instructions. The launcher
keeps those instructions with the saved run and includes them on retries.

The launcher reads the selected sprint's mode before starting or resuming
Codex. Managed sprints, including entries without a mode, exit with status 2
and use the managed workflow. A single invocation authorizes starting a
planned YOLO sprint when no other sprint is active, then running it through
the project's quality gates and handover. In unattended mode, `codex-cli`
automatically accepts approval requests using the original APEX CI/CD
launcher settings. MCP approval follows the CLI configuration and its global
approval fallback. Project and environment requirements for external actions
and live reviews still apply.

The launcher displays the effective YOLO Speed and Time limit before starting.
New FAST and NORMAL sprints default to unit tests and no regression. Select
DETAILED when regression is needed. See the [sprint configuration rules](../rules/generic/sprint_definition.md#yolo-speed-and-time-limit).

Set `Time limit: SECONDS` in the YOLO sprint or pass `--time-limit SECONDS`
to override it for one invocation. The range is 1–86,400 seconds. With
neither setting, the sprint has no elapsed limit. The launcher passes the
deadline to the manager, caps each broker turn by the time remaining, and
stops on expiry with status 124. Resume explicitly to start a fresh budget.
The manager checkpoints required validation that could not fit. Cleanup or a
job already supervised independently may continue after the deadline.

Each invocation makes up to ten attempts. Set `--timeout SECONDS` to use a
turn timeout from 1 to 86,400 seconds per attempt. It defaults to 86,400
seconds (24 hours), the broker maximum. Pass the flag with `--continue` to
set the timeout when resuming. The launcher prints the directory
containing the prompt, chat state, and separate assistant and diagnostic logs.
Exit zero requires both a successful CLI invocation and a marked final answer
ending in `Sprint status: COMPLETE`. A final `Sprint retry: STOP` with
`Sprint status: INCOMPLETE` ends retries so an operator can act.

After resolving the blocker, use the printed resume command or run:

```bash
bash RUPStrikesBack/bin/sprint-finalize.sh --sprint E.17 --continue
```

The pointer under `.codex-cli/sprint-finalize/` selects the last saved run
for that sprint in this checkout. `--continue RUN_DIR` selects a particular
run. Keep the printed run directory until completion and exclude local broker
state and logs from version control. The runner verifies the saved sprint and
checkout before continuing. A busy broker returns immediately with exit 75.
When the saved thread has a pending turn, the runner attempts to interrupt
that turn once and resubmit to the same thread. Use `--interrupt-pending` with
`--continue` to request that interruption on the first attempt. If the broker
reports that a saved thread is unavailable, the launcher preserves the state
and exits.

Teams adopting the launcher alongside an existing local runner can keep
their sprint-specific requirements in local policy or pass them through
`--extra-prompt`. The shared launcher stores a checkout record with new runs.
Older APEX CI/CD run directories should be resumed with their original launcher.

Run the focused checks from the method checkout with
`python3 tests/test_sprint_finalize.py`. They use a mock client and leave real
sprints untouched.
