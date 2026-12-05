# Restore APEX CI/CD launcher approval settings

The shared launcher was adapted from the APEX CI/CD project-local
`bin/sprint-finalize.sh` at `308e9bac`. The original passes `--interactive false`
and sets `--approval`, `--approval-command`, `--approval-file`, and
`--approval-permissions` to `accept`. The shared implementation introduced
`decline` for those categories and an explicit MCP override.

**SFA-1 · RSB-25.** Restore the original argument list. Broker approval requests
are accepted according to the original settings. MCP approval follows the CLI
configuration and its global fallback. The change uses the existing broker
flags and keeps the launcher interface and saved state format.

On 2026-12-05 the maintainer approved this correction for 2.6.1 to restore
source-launcher behavior. The originating shared method release is 2.6.0.
See the [launcher diff](files/launcher-approvals.patch) and the
[2.6.1 release plan](../releases/2.6.1.md).
