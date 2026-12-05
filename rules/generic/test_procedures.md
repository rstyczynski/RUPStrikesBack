# Test Procedures

Combined procedures for Test Architect (Phase 2) and Test Executor (Phase 4).

---

## Part 1: Test Architect Procedure

**When:** During Phase 2 (Design), after writing the design document.
**Input:** Design document with `### Testing Strategy` and the `Test:`, `Regression:`, and optional `Regression scope:` parameters from PLAN.md.
**Output:** Test specifications embedded in design.md, test skeletons in `tests/`, `new_tests.manifest`.

### Step 1: Detect Test Scope

Read the `Test:` field from PLAN.md (or Phase 0 banner):

| Test: Value | Action |
|-------------|--------|
| `smoke` | Create smoke test specs and skeletons in `tests/smoke/` |
| `unit` | Create unit test specs and skeletons in `tests/unit/` |
| `integration` | Create integration test specs and skeletons in `tests/integration/` |
| `none` | Note "no new tests; regression only" — skip to Step 5 |

### Step 2: Write Test Specifications

Append `## Test Specification` section to `sprint_N_design.md`:

```markdown
## Test Specification

Sprint Test Configuration:
- Test: [value from PLAN.md]
- Mode: [value from PLAN.md]

### Smoke Tests (if applicable)

#### SM-1: [Critical Functionality Check]
- **What it verifies:** [most important behavior]
- **Pass criteria:** [expected result]
- **Why smoke:** [why critical for fast gate]
- **Target file:** tests/smoke/test_[name].sh

### Unit Tests (if applicable)

#### UT-1: [Function Under Test]
- **Input:** [defined input]
- **Expected Output:** [exact expected output]
- **Edge Cases:** [boundary conditions]
- **Isolation:** [mocks/stubs needed]
- **Target file:** tests/unit/test_[component].sh

### Integration Tests (if applicable)

#### IT-1: [End-to-End Scenario]
- **Preconditions:** [infrastructure, secrets, tools]
- **Steps:** [ordered sequence]
- **Expected Outcome:** [observable result]
- **Verification:** [how to assert]
- **Target file:** tests/integration/test_[domain].sh

### Traceability

| Backlog Item | Smoke | Unit Tests | Integration Tests |
|--------------|-------|------------|-------------------|
| PBI-N | SM-1 | UT-1, UT-2 | IT-1 |
```

### Step 3: Create Test Skeletons

For each test case, append to the appropriate file in `tests/`:

**Principles:**
- One file per component/domain, NOT per sprint
- New test cases are appended as functions to existing files
- Use `# TODO: implement` markers where code-under-test will be called
- Skeletons must be runnable — they fail (red) before implementation

**Skeleton template:**

```bash
test_UT1_function_name() {
    echo "=== UT-1: [Function Under Test] ==="

    # Setup
    local input="test input"
    local expected="expected output"

    # Execute
    # TODO: implement — call the function under test
    local actual=""

    # Assert
    if [[ "$actual" == "$expected" ]]; then
        echo "PASS: UT-1"
        return 0
    else
        echo "FAIL: UT-1 — expected '$expected', got '$actual'"
        return 1
    fi
}
```

### Step 4: Write New-Tests Manifest

Create `progress/sprint_N/new_tests.manifest`:

```text
# Sprint N new tests — used by tests/run.sh --new-only

# Smoke tests
smoke:test_critical.sh

# Unit tests (specific functions)
unit:test_emit.sh:test_UT1_function_name
unit:test_emit.sh:test_UT2_edge_cases

# Integration tests (specific functions)
integration:test_sli.sh:test_IT1_full_pipeline
```

Format: `suite:script[:function]`
- If no function specified, entire script is new
- Used by `--new-only` flag to run only sprint's new tests

### Step 5: Register in Component Manifest

Add new test entries to appropriate component manifest in `tests/manifests/`:

```text
# tests/manifests/component_emit.manifest
unit:test_emit.sh
integration:test_sli.sh
```

### Optional: Audit and partition validation groups

During design, record each affected group's requirements and risks, source and
shared-tool dependencies, environment prerequisites, measured or estimated
cost, and overlap. Explain which groups are included or excluded. Justify
the `Test:` and `Regression:` levels, component scope, focused development
checks and final qualification. Use fast identity and trust checks before
expensive setup when those risks apply. Reconcile any changes to the plan
through the sprint procedure before construction. Confirm both selections
through the normal managed or YOLO design approval path.

When the approved selection would execute identical assertions in both
phases, the test specification may assign them to one phase. For the shell
runner convention, keep Phase A in `new_tests.manifest` and record the
Phase B selection in `existing_tests.manifest` alongside it. Both use
`suite:script[:function]`. Other toolchains may use equivalent exact
selectors in the project test profile. Check the effective selections at
the configured levels, expanding whole-script entries when necessary. The
two selections must be disjoint, and their union must equal the approved
set of checks in the applicable suite or component. List the exact selection for
each required gate and confirm each has runnable checks. Resolve a gap or
empty required gate through the sprint procedure before execution.

Document repeat triggers for changes to source, shared tools, dependencies,
policy, trust boundaries or relevant environments. Reuse inputs with verified
pins and setup with verified ownership, isolation, reset and cleanup. Cite
prior evidence with its tested revision and applicable inputs. Run fresh
affected checks when those inputs change. Compare equivalent workloads,
including setup and repeated checks, before claiming savings.

### Step 6: Verify Skeletons Run

Run only the configured new-code levels against the sprint manifest.
For example, use the unit gate when the sprint selects unit tests.

```bash
tests/run.sh --unit --new-only progress/sprint_N/new_tests.manifest
```

### Step 7: Update PROGRESS_BOARD.md

Set Backlog Item status to `test_specified`.

---

## Part 2: Test Executor Procedure

**When:** Phase 4 (Quality Gates), after construction is complete.
**Input:** Implementation code, test skeletons filled, `Test:` and `Regression:` parameters.
**Output:** Test logs, `sprint_N_tests.md`, PROGRESS_BOARD updates.

### Gate Execution Order

```
Phase A: New-Code Gates (per Test: parameter)
    A1 Smoke → A2 Unit → A3 Integration

Phase B: Regression Gates (per Regression: parameter, after Phase A passes)
    B1 Smoke → B2 Unit → B3 Integration
```

Each gate must pass before proceeding to the next. If the accepted design
partitions coverage, validate all effective selections before the first gate
or any external fixture setup.

### Mandatory Log Artifacts

**Every gate execution MUST produce a timestamped log file.**

```bash
TS="$(date -u '+%Y%m%d_%H%M%S')"
LOG="progress/sprint_N/test_run_<gate>_${TS}.log"
tests/run.sh --<level> [flags] 2>&1 | tee "$LOG"
echo "Test log: $LOG"
```

Gate names: `A1_smoke`, `A2_unit`, `A3_integration`, `B1_smoke`, `B2_unit`, `B3_integration`

### Phase A: New-Code Gates

Run the Phase A selection from `new_tests.manifest`. An accepted partition
may include existing assertions that qualify the changed behavior in Phase A.
Count these assertions once in the coverage union.

**Gate A1 — Smoke** (if `Test:` includes `smoke`):
```bash
TS="$(date -u '+%Y%m%d_%H%M%S')"
LOG="progress/sprint_N/test_run_A1_smoke_${TS}.log"
tests/run.sh --smoke --new-only progress/sprint_N/new_tests.manifest 2>&1 | tee "$LOG"
```

**Gate A2 — Unit** (if `Test:` includes `unit`):
```bash
TS="$(date -u '+%Y%m%d_%H%M%S')"
LOG="progress/sprint_N/test_run_A2_unit_${TS}.log"
tests/run.sh --unit --new-only progress/sprint_N/new_tests.manifest 2>&1 | tee "$LOG"
```

**Gate A3 — Integration** (if `Test:` includes `integration`):
```bash
TS="$(date -u '+%Y%m%d_%H%M%S')"
LOG="progress/sprint_N/test_run_A3_integration_${TS}.log"
tests/run.sh --integration --new-only progress/sprint_N/new_tests.manifest 2>&1 | tee "$LOG"
```

### Phase B: Regression Gates (per Regression: parameter, after Phase A passes)

For an accepted partition, use the exact Phase B selector for each required
gate and record it
with the timestamped log. Use `--new-only <path-to-existing_tests.manifest>`
only if the project runner documents that this option selects the supplied
manifest exactly. Check that the selected checks still cover the accepted
scope and that affected evidence is fresh.

Without an accepted partition, run the full suite at the configured levels,
or the component selected by `Regression scope:`. The commands below show
that default path. Gate order and logging apply to both paths.

**Gate B1 — Smoke Regression** (if `Regression:` includes `smoke`):
```bash
TS="$(date -u '+%Y%m%d_%H%M%S')"
LOG="progress/sprint_N/test_run_B1_smoke_${TS}.log"
tests/run.sh --smoke [--component <scope>] 2>&1 | tee "$LOG"
```

**Gate B2 — Unit Regression** (if `Regression:` includes `unit`):
```bash
TS="$(date -u '+%Y%m%d_%H%M%S')"
LOG="progress/sprint_N/test_run_B2_unit_${TS}.log"
tests/run.sh --unit [--component <scope>] 2>&1 | tee "$LOG"
```

**Gate B3 — Integration Regression** (if `Regression:` includes `integration`):
```bash
TS="$(date -u '+%Y%m%d_%H%M%S')"
LOG="progress/sprint_N/test_run_B3_integration_${TS}.log"
tests/run.sh --integration [--component <scope>] 2>&1 | tee "$LOG"
```

### Retry Policy

| Mode | Retries 1-4 | Retry 5 | Retries 6-10 | After 10 |
|------|-------------|---------|--------------|----------|
| Managed | Auto fix-and-rerun | Human escalation | Continue if approved | Sprint `failed` |
| YOLO | Auto fix-and-rerun | Auto | Auto | Sprint `failed` |

**Human escalation options (retry 5, managed mode):**
1. Continue retrying (grant 5 more attempts)
2. Mark sprint `failed` and stop
3. Reclassify failure (see `test_failure_classification.md`)

### YOLO Time Limit

Use the [manager's deadline procedure](../../.claude/commands/rup-manager.md#yolo-speed-and-time-budget)
before starting gates and retries. Record configured gates omitted at the
deadline as `NOT RUN`, with the reason and any partial execution evidence.
Keep required coverage pending until it is verified or an applicable approved
change to coverage takes effect.

### YOLO Mode Thresholds

| Test Level | Required Pass Rate |
|------------|-------------------|
| Smoke | 100% (no exceptions) |
| Unit | 100% (no exceptions) |
| Integration | ≥80% with failures documented |

### On Failure

1. Capture failure details (test name, error, stack trace)
2. Hand failure report to Constructor
3. Constructor fixes the code
4. Test Executor re-runs the failing gate
5. Repeat until pass or retries exhausted

### Output: sprint_N_tests.md

```markdown
# Sprint N — Test Execution Results

## Summary

| Gate | Result | Retries | Pass Rate |
|------|--------|---------|-----------|
| A1 Smoke | PASS | 0 | 100% |
| A2 Unit | PASS | 1 | 100% |
| A3 Integration | PASS | 0 | 100% |
| B2 Unit | PASS | 0 | 100% |
| B3 Integration | PASS | 0 | 100% |

## Artifacts

| Gate | Log File |
|------|----------|
| A1 Smoke | `test_run_A1_smoke_20240115_143022.log` |
| A2 Unit | `test_run_A2_unit_20240115_143045.log` |
| ... | ... |

## Failures (if any)

### Retry 1 — A2 Unit
- **Test:** test_emit.sh:test_UT1_function_name
- **Error:** Expected 'success', got 'error'
- **Fix:** Corrected return value handling in emit.sh:45
- **Result:** Pass on retry 2
```

### Update PROGRESS_BOARD.md

After each gate:
- `smoke_passed` — A1 passed
- `unit_tested` — A2 passed
- `integration_tested` — A3 passed
- `tested` — All Phase A + Phase B passed
- `failed` — Retries exhausted
