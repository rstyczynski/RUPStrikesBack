# Bootstrap sprint IDs

Source: Maintainer request on 2026-12-30 to correct sprint IDs in the
upstream bootstrap plan and include the README update. The originating
method revision, intake tip, and published 2.7.0 release baseline are
`34bcb07491218282e8c10ea0037832a0d086743d`. The review commit carries the
proposed changes alongside this record.

## Proposed changes

- **BSI-1 (PATCH).** Give new bootstrap plans stable phase-based sprint
  headings `I.0`, `I.1`, and `E.1`. Align the shared adoption guidance and
  the bootstrap project templates. Preserve the plan's assignments and
  coverage. Verify that only `I.0` is preselected and that all 16 assigned
  backlog IDs resolve. Existing projects keep their recorded sprint IDs.
- **BSI-2 (PATCH).** Use the maintained bootstrap prompt URL in all README
  formats. The prompt reports the active sprint from the installed plan, so
  it can still guide projects pinned to the numeric bootstrap. Verify that
  all three README formats agree and that the prompt still selects the
  published revision for new installations.

On 2026-12-30, maintainer Ryszard Styczynski approved BSI-1 and BSI-2
for 2.7.1 from the 2.7.0 baseline above. See the
[release plan](../releases/2.7.1.md).

The README's changed text and bootstrap example can be rendered with
Asciidoctor and Pandoc. A complete diagram rebuild requires the
`asciidoctor-diagram` extension.
