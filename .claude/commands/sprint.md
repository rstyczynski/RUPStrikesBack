# /sprint — Sprint Management

Manage sprints in `PLAN.md`.

## Usage

```
/sprint create [<N>] [--title <title>] [--items <ID1,ID2,...>] [--mode <managed|YOLO>]
                     [--speed <FAST|NORMAL|DETAILED>] [--time-limit <seconds|none>]
/sprint status [<N>]
/sprint close [<N>]
/sprint start [<N>]
```

## Operations

### create

Create a new sprint entry in `PLAN.md`.

**Steps:**
1. Read `PLAN.md` to find the next sprint ID under the adopted convention (or use the provided ID).
2. Read `BACKLOG.md` to validate item IDs
3. Resolve title, mode, backlog items and any requested test settings.
   Ask for missing selections when interactive. For automated configuration,
   use the applicable defaults without an extra confirmation. In interactive
   managed mode, ask for new-code and regression levels if unspecified.
4. For YOLO, show Speed and Time limit as available options and report the
   effective Speed, Time limit, Test, and Regression. Always write `Speed:`
   when creating a YOLO sprint or changing a sprint's mode to YOLO,
   including when NORMAL was defaulted. Validate
   coverage and time limit against the sprint definition.
5. Append sprint to `PLAN.md`
6. Update `PROGRESS_BOARD.md` — add items with status "Planned"

### status

Show sprint status.

**Steps:**
1. Read `PLAN.md`
2. If N provided, show that sprint; otherwise show active sprint (Status: Progress)
3. Display status, mode, effective YOLO speed and time limit, test and regression requirements, items, and progress from PROGRESS_BOARD.md

### start

Start a sprint (transition from Planned to Progress).

**Steps:**
1. Verify sprint exists and has Status: Planned
2. Update sprint status to "Progress" in `PLAN.md`
3. Update `PROGRESS_BOARD.md` — items to "under_analysis"

### close

Complete a sprint.

**Steps:**
1. Verify the applicable quality gates in the sprint's evidence directory
   (stock path `progress/sprint_N/sprint_N_tests.md`). When the wrapper applies,
   resolve paths under P0.3 and use the accepted review or experiment evidence
   for non-code work under P1.
2. When P9 applies, verify the live handover record, including the managed
   Product Owner's recorded acceptance, or the explicit waiver in the accepted sprint
   description. Reference a waiver in the wrap-up record.
3. Update sprint status to "Done" in `PLAN.md`.
4. Update `PROGRESS_BOARD.md` and move the applicable items to "Done".
5. Optionally prompt for retrospective notes.

---

## Format

See `rules/generic/sprint_definition.md` for full specification.

```markdown
## Sprint <N> - <Title>

Status: Planned | Progress | Done
Mode: managed | YOLO
Speed: <FAST | NORMAL | DETAILED, YOLO only>
Time limit: <seconds | none, optional for YOLO>
Test: <smoke | unit | integration | none>
Regression: <smoke | unit | integration | none>

<Optional: 1-2 sentences of context>

Backlog Items:

* <ID>. <Title>
```

## Required Fields

| Field | Values | Default |
|-------|--------|---------|
| Status | `Planned`, `Progress`, `Done` | `Planned` |
| Mode | `managed`, `YOLO` | `managed` |
| Speed (new YOLO entries) | `FAST`, `NORMAL`, `DETAILED` | `NORMAL` |
| Time limit (optional, YOLO) | 1–86400 seconds, `none` | `none` |
| Test | `smoke`, `unit`, `integration`, `none` | By mode and speed |
| Regression | `smoke`, `unit`, `integration`, `none` | By mode and speed |

## Validation

Before saving, verify:

| Check | Rule |
|-------|------|
| Sprint N | Sequential, no gaps in the stock convention. Apply the project's documented phase-ID convention where adopted. |
| Status | Valid value |
| Mode | Valid value |
| YOLO profile | Speed shown explicitly in new entries. Time limit and coverage valid for the profile. |
| Test | Required, valid values |
| Regression | Required, valid values |
| Items exist | All IDs must exist in BACKLOG.md |
| No duplicates | Item cannot be in multiple active sprints |

## Status Transitions

```
Planned → Progress → Done
                  → Failed
```

- `Planned → Progress`: When `/sprint start` or `/rup-manager` begins
- `Progress → Done`: When `/sprint close` after all gates pass
- `Progress → Failed`: When quality gates fail after retries exhausted
