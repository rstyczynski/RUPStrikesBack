# Codex CLI sprint runner proposal

The source is APEX CI/CD's local sprint launcher, its two prompt templates
and regression suite at commit `308e9bac`. The latest source change was
`cce5305d`. The originating project pinned RUP Strikes Back at
`a875404e4452f77d3c16e08e3e1ab8c0afe5be38`.

| ID | Maintainer disposition | Capability and acceptance check |
| --- | --- | --- |
| CR-1 | Approved | Run a selected project's sprint through the custom broker with live output and retained logs. Cover explicit and default project selection, literal extra prompts, and completion detection. |
| CR-2 | Approved | Retry and resume the same chat and recover a pending turn once. Cover retry limits, interruptions, an unavailable or busy broker, and checkout isolation. |
| CR-3 | Approved | Follow project rules for authorization, acceptance, and evidence. Cover generic prompt rendering, unattended CLI approval settings, and stopping at an operator checkpoint. |
| CR-4 | Project-local | Keep APEX-specific repository naming, publication, screenshot galleries, and transcript formats in the originating project's instructions. |

On 2026-12-04 the maintainer approved local integration of CR-1 through CR-3
as 2.5.0. Follow the [release plan](../releases/2.5.0.md) for the branch
point and verification. The implementation is in the
[launcher](../../bin/sprint-finalize.sh), the
[master prompt](../../etc/sprint-finalize-master.prompt), the
[retry prompt](../../etc/sprint-finalize-retry.prompt), and the
[regression tests](../../tests/test_sprint_finalize.py).
