# Construction implementation detail

Maintainer request, 2026-12-05. The published baseline and methodology branch tip are 2.5.2, `dbe0ae9040a07659406334971287ef073b282e59`. The [proposed edits](files/construction.patch) use a generic example.

| ID | Source and finding | Correction and acceptance criterion | Disposition |
| --- | --- | --- | --- |
| CON-1 | GENERAL_RULES, Implementation notes and Implementation Documentation Requirements. The template calls for design details and emphasizes user documentation. | Clarify the existing per-item implementation summary. A maintainer can trace actual technologies, modules, dependencies, significant variables and interfaces, behavior, failure handling and evidence. Detail scales with the change. | Approved for 2.6.0 |
| CON-2 | Constructor Steps 6 and 7 ask for an artifact table and a generic design confirmation. | Make the authoring prompt concrete and check paths, contracts and qualification against source and evidence. Depends on CON-1. | Approved for 2.6.0 |

The Codex construction adapter delegates to the canonical Constructor for code-bearing iterations and approved prototypes. Existing artifact paths and section structure are preserved.

On 2026-12-05 the maintainer approved CON-1 and CON-2 for the existing candidate at `3b2c6e3b85fe5ce98570395479911667fa473c08`. Together they clarify the existing implementation record and its review without introducing a new artifact. The finalizer feature keeps the combined release at MINOR. See the [amended release plan](../releases/2.6.0.md).
