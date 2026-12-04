# Sprint finalizer timeout

The maintainer requested a `--timeout` option so an operator can specify
`--timeout 85000` with `--continue`. The originating revision is
`dbe0ae9040a07659406334971287ef073b282e59`, the 2.5.2 release and the
verified tip of `release/2.5.2` at intake.

**SFT-1** adds an optional timeout in seconds for each Codex broker attempt.
It preserves the 86,400-second default and accepts values from 1 to 86,400.
The resume command printed after an interruption retains a custom timeout.
The change belongs in the shared launcher and has no new dependencies.

SFT-1 is a backward-compatible addition. On 2026-12-05, the maintainer
approved it as the sole product change for 2.6.0 from the verified 2.5.2
commit. See the [release plan](../releases/2.6.0.md) and
[proposed patch](files/timeout.patch).
