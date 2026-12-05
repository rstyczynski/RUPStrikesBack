#!/usr/bin/env bash
umask 077
unset CDPATH

sprint=""
project_dir="."
extra_prompt=""
continue_dir=""
continue_run=false
interrupt_pending=false
# The Codex broker rejects turn timeouts above 24 hours.
readonly broker_max_timeout_seconds=86400
broker_timeout_seconds=$broker_max_timeout_seconds
SECONDS=0
requested_time_limit=""

usage() {
    cat <<'USAGE'
Usage: sprint-finalize.sh --sprint ID [--project-dir DIR] [--continue [RUN_DIR]]
                         [--interrupt-pending] [--timeout SECONDS] [--time-limit SECONDS]
                         [--extra-prompt TEXT]

  --sprint ID          YOLO sprint to start or complete (required).
  --project-dir DIR    Target project root (defaults to the current directory).
  --continue          Resume this sprint's last saved chat in this checkout.
                      An optional RUN_DIR selects a specific previous run.
                      An active-turn error triggers one automatic recovery
                      with --interrupt-pending in the same saved chat.
  --interrupt-pending With --continue, interrupt the saved chat's active turn
                      before the first attempt (explicit recovery after Ctrl-C).
  --timeout SECONDS    Turn timeout per attempt (1–86400, default 86400).
  --time-limit SECONDS Total elapsed limit, including retries (1–86400).
                      Overrides the sprint's Time limit. Default: none.
  --extra-prompt TEXT  Additional instructions for this sprint; may be repeated.
  -h, --help          Show this help.

USAGE
}

valid_seconds() {
    [[ "$1" =~ ^[0-9]{1,5}$ ]] && (( 10#$1 >= 1 && 10#$1 <= broker_max_timeout_seconds ))
}

while [ "$#" -gt 0 ]; do
    case "$1" in
        --interrupt-pending)
            interrupt_pending=true
            shift
            ;;
        --continue)
            continue_run=true
            shift
            if [ "$#" -gt 0 ] && [[ "$1" != -* ]]; then
                continue_dir="$1"
                shift
            fi
            ;;
        --sprint|--project-dir|--timeout|--time-limit|--extra-prompt)
            if [ "$#" -lt 2 ] || [ -z "$2" ]; then
                printf 'Option %s requires a nonempty value.\n' "$1" >&2
                exit 2
            fi
            case "$1" in
                --sprint) sprint="$2" ;;
                --project-dir) project_dir="$2" ;;
                --timeout|--time-limit)
                    if ! valid_seconds "$2"; then
                        printf 'Option %s requires a whole number of seconds from 1 to %s.\n' \
                            "$1" "$broker_max_timeout_seconds" >&2
                        exit 2
                    fi
                    if [ "$1" = --timeout ]; then
                        broker_timeout_seconds=$((10#$2))
                    else
                        requested_time_limit=$((10#$2))
                    fi
                    ;;
                --extra-prompt)
                    if [ -n "$extra_prompt" ]; then
                        extra_prompt+=$'\n\n'
                    fi
                    extra_prompt+="$2"
                    ;;
            esac
            shift 2
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            printf 'Unknown option: %s\n' "$1" >&2
            usage >&2
            exit 2
            ;;
    esac
done

if [ "$interrupt_pending" = true ] && [ "$continue_run" != true ]; then
    printf 'Option --interrupt-pending requires --continue.\n' >&2
    exit 2
fi

if [ -z "$sprint" ]; then
    printf 'Option --sprint is required.\n' >&2
    usage >&2
    exit 2
fi

case "$sprint" in
    *[!a-zA-Z0-9._-]*|.*|-*)
        printf 'Invalid sprint ID: %s\n' "$sprint" >&2
        exit 2
        ;;
esac

launcher_root=$(cd -- "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P) || exit 1
# Resolve caller-relative paths before switching to the target checkout.
if [ -n "$continue_dir" ]; then
    continue_dir=$(cd -- "$continue_dir" && pwd -P) || exit 2
fi
project_root=$(cd -- "$project_dir" && pwd -P) || exit 2
cd -- "$project_root" || exit 2
if [ ! -f AGENTS.md ] || [ ! -f PLAN.md ]; then
    printf 'Expected AGENTS.md and PLAN.md at the project root: %s\n' "$project_root" >&2
    exit 2
fi

plan_file=PLAN.md
if [ "$project_root" = "$launcher_root" ] && [ -f RSB_PLAN.md ]; then
    plan_file=RSB_PLAN.md
fi

require_yolo() {
    # Read the selected sprint's metadata, ignoring fenced examples and
    # comparing its ID literally (phase-based IDs contain dots).
    local metadata mode plan_speed plan_limit
    metadata=$(awk -v sprint="$sprint" -v plan="$plan_file" '
        { sub(/\r$/, "") }
        /^[ ]?[ ]?[ ]?(```|~~~)/ {
            line = $0
            sub(/^ */, "", line)
            char = substr(line, 1, 1)
            count = 0
            while (substr(line, count + 1, 1) == char) count++
            if (!fence) {
                fence = char
                width = count
            } else if (char == fence && count >= width &&
                       substr(line, count + 1) ~ /^[[:space:]]*$/) {
                fence = ""
            }
            next
        }
        fence { next }
        /^##?[[:space:]]/ {
            if (plan == "RSB_PLAN.md") {
                selected = $1 == "##" && $2 == "RSB" && $3 == "Sprint" &&
                           ("id:" $4) == ("id:" sprint)
            } else {
                selected = $1 == "##" && $2 == "Sprint" &&
                           ("id:" $3) == ("id:" sprint)
            }
            if (selected) matches++
            next
        }
        selected && /^[[:blank:]]*Mode[[:blank:]]*:/ {
            modes++
            sub(/^[^:]*:[[:blank:]]*/, "")
            sub(/[[:blank:]]*$/, "")
            mode = tolower($0)
        }
        selected && /^[[:blank:]]*(Speed|Time limit)[[:blank:]]*:/ {
            key = $0
            sub(/:.*/, "", key)
            gsub(/^[[:blank:]]+|[[:blank:]]+$/, "", key)
            sub(/^[^:]*:[[:blank:]]*/, "")
            sub(/[[:blank:]]*$/, "")
            count_fields[key]++
            fields[key] = $0
        }
        END {
            if (!matches) print "missing"
            else if (matches != 1 || modes > 1) print "ambiguous"
            else if (!modes || mode == "managed") print "managed"
            else if (mode == "yolo") {
                speed = toupper(fields["Speed"])
                limit = tolower(fields["Time limit"])
                if (!count_fields["Speed"]) speed = "NORMAL"
                if (!count_fields["Time limit"]) limit = "none"
                if (count_fields["Speed"] > 1 || count_fields["Time limit"] > 1 ||
                    speed !~ /^(FAST|NORMAL|DETAILED)$/ || limit !~ /^(none|[0-9]+)$/)
                    print "invalid-profile"
                else print "yolo", speed, limit
            }
            else print "invalid"
        }
    ' "$plan_file") || return 2
    read -r mode plan_speed plan_limit <<< "$metadata"
    case "$mode" in
        yolo)
            if [ "$plan_limit" != none ]; then
                if ! valid_seconds "$plan_limit"; then
                    printf 'Sprint %s Time limit must be none or whole seconds from 1 to %s.\n' \
                        "$sprint" "$broker_max_timeout_seconds" >&2
                    return 2
                fi
                plan_limit=$((10#$plan_limit))
            fi
            yolo_speed=$plan_speed
            time_limit=${requested_time_limit:-$plan_limit}
            return 0
            ;;
        invalid-profile)
            printf 'Sprint %s has invalid or duplicate Speed or Time limit in %s.\n' "$sprint" "$plan_file" >&2
            ;;
        managed)
            printf 'Sprint %s is managed in %s. sprint-finalize only runs YOLO sprints. Use the managed workflow.\n' \
                "$sprint" "$plan_file" >&2
            ;;
        missing)
            printf 'Sprint %s was not found in %s.\n' "$sprint" "$plan_file" >&2
            ;;
        *)
            printf 'Sprint %s has %s mode metadata in %s. sprint-finalize requires an explicit YOLO mode.\n' \
                "$sprint" "$mode" "$plan_file" >&2
            ;;
    esac
    return 2
}

require_yolo || exit $?
readonly invocation_time_limit=$time_limit
printf 'Sprint %s | YOLO | Speed: %s | Time limit: %s\n' "$sprint" "$yolo_speed" "$invocation_time_limit" >&2
deadline=""
if [ "$invocation_time_limit" != none ]; then
    now=$(date +%s) || exit 1
    deadline=$((now + invocation_time_limit - SECONDS))
fi

# Only a run-directory pointer is stored here; chat state stays with its logs.
resume_dir="$project_root/.codex-cli/sprint-finalize"
resume_file="$resume_dir/$sprint.last-run"
if [ "$continue_run" = true ] && [ -z "$continue_dir" ]; then
    if [ ! -r "$resume_file" ] || [ ! -s "$resume_file" ]; then
        printf 'No saved run for Sprint %s in this checkout.\n' "$sprint" >&2
        exit 2
    fi
    continue_dir=$(cat "$resume_file") || exit 1
    if [ -z "$continue_dir" ] || [ ! -d "$continue_dir" ]; then
        printf 'Saved run directory for Sprint %s is unavailable: %s\n' \
            "$sprint" "$continue_dir" >&2
        exit 2
    fi
fi

# Templates are plain text. Replace only the supported placeholders; never eval.
master_file="$launcher_root/etc/sprint-finalize-master.prompt"
retry_file="$launcher_root/etc/sprint-finalize-retry.prompt"
for template_file in "$master_file" "$retry_file"; do
    if [ ! -r "$template_file" ] || [ ! -s "$template_file" ]; then
        printf 'Prompt template is unreadable or empty: %s\n' "$template_file" >&2
        exit 1
    fi
done
master_template=$(cat "$master_file") || exit 1
retry_template=$(cat "$retry_file") || exit 1
prompt=${master_template//'${sprint}'/"$sprint"}

if [ -n "$continue_dir" ]; then
    for saved_file in thread.json sprint.txt project-root.txt prompt.txt; do
        if [ ! -r "$continue_dir/$saved_file" ] || [ ! -s "$continue_dir/$saved_file" ]; then
            printf 'Cannot continue: missing or empty %s/%s\n' "$continue_dir" "$saved_file" >&2
            exit 2
        fi
    done
    saved_sprint=$(cat "$continue_dir/sprint.txt") || exit 1
    if [ "$saved_sprint" != "$sprint" ]; then
        printf 'Cannot continue Sprint %s from Sprint %s state.\n' "$sprint" "$saved_sprint" >&2
        exit 2
    fi
    saved_root=$(cat "$continue_dir/project-root.txt") || exit 1
    if [ "$saved_root" != "$project_root" ]; then
        printf 'Cannot continue a run from a different project checkout: %s\n' "$saved_root" >&2
        exit 2
    fi
    prompt=$(cat "$continue_dir/prompt.txt") || exit 1
fi

if [ -n "$extra_prompt" ]; then
    prompt+="

Additional instructions for Sprint ${sprint}:
${extra_prompt}"
fi

for command_name in codex-cli tee awk mkfifo; do
    if ! command -v "$command_name" >/dev/null 2>&1; then
        printf 'Required command not found: %s\n' "$command_name" >&2
        exit 1
    fi
done

if [ -n "$continue_dir" ]; then
    run_dir="$continue_dir"
    log_dir=$(mktemp -d "$run_dir/continue.XXXXXX") || exit 1
else
    run_dir=$(mktemp -d "${TMPDIR:-/tmp}/sprint-finalize.XXXXXX") || exit 1
    log_dir="$run_dir"
    printf '%s\n' "$sprint" > "$run_dir/sprint.txt" || exit 1
    printf '%s\n' "$project_root" > "$run_dir/project-root.txt" || exit 1
fi
state_file="$run_dir/thread.json"
prompt_tmp=$(mktemp "$run_dir/prompt.XXXXXX") || exit 1
printf '%s\n' "$prompt" > "$prompt_tmp" || exit 1
mv -f "$prompt_tmp" "$run_dir/prompt.txt" || exit 1
mkdir -p "$resume_dir" || exit 1
max_attempts=10

next_prompt="$prompt"
new_chat=(--new)
interrupt_args=()
active_recovery_attempted=$interrupt_pending
if [ "$interrupt_pending" = true ]; then
    interrupt_args=(--interrupt-pending)
fi
if [ -n "$continue_dir" ]; then
    new_chat=()
    next_prompt=${retry_template//'${sprint}'/"$sprint"}
    next_prompt=${next_prompt//'${rc}'/'interrupted run'}
    next_prompt=${next_prompt//'${prompt}'/"$prompt"}
fi

save_resume_pointer() {
    [ -s "$state_file" ] || return 0
    resume_tmp=$(mktemp "$resume_file.XXXXXX") &&
        printf '%s\n' "$run_dir" > "$resume_tmp" &&
        mv -f "$resume_tmp" "$resume_file"
}

print_resume() {
    {
        printf '\nResume with: bash %q --project-dir %q --sprint %q --continue %q' \
            "$launcher_root/bin/sprint-finalize.sh" "$project_root" "$sprint" "$run_dir"
        if [ "$broker_timeout_seconds" -ne "$broker_max_timeout_seconds" ]; then
            printf ' --timeout %s' "$broker_timeout_seconds"
        fi
        if [ -n "$requested_time_limit" ]; then
            printf ' --time-limit %s' "$requested_time_limit"
        fi
        printf '\n'
    } >&2
}

on_interrupt() {
    save_resume_pointer
    print_resume
    exit "$1"
}
trap 'on_interrupt 130' INT
trap 'on_interrupt 143' TERM

printf 'Logs: %s\n' "$log_dir" >&2
print_resume

stop_at_time_limit() {
    printf '\nSprint %s reached its elapsed time limit. Logs: %s\n' "$sprint" "$log_dir" >&2
    print_resume
    exit 124
}

for ((attempt = 1; attempt <= max_attempts; attempt++)); do
    if [ "$attempt" -gt 1 ]; then
        require_yolo || exit $?
    fi
    output_file="$log_dir/attempt-$attempt.txt"
    diagnostic_file="$log_dir/attempt-$attempt-stderr.txt"
    diagnostic_pipe="$log_dir/attempt-$attempt-stderr.pipe"
    answer_file="$log_dir/attempt-$attempt-last-answer.txt"

    attempt_timeout=$broker_timeout_seconds
    attempt_prompt=$next_prompt
    if [ -n "$deadline" ]; then
        remaining=$((invocation_time_limit - SECONDS))
        if [ "$remaining" -le 0 ]; then stop_at_time_limit; fi
        if [ "$remaining" -lt "$attempt_timeout" ]; then attempt_timeout=$remaining; fi
        attempt_prompt+="

Sprint invocation time limit: $invocation_time_limit seconds.
Deadline: Unix epoch $deadline. This deadline applies across retries.
Apply the manager time-budget procedure. Reserve time for cleanup and a
checkpoint, and report unfinished required gates with their evidence."
    fi

    printf '\nAttempt %s/%s\n\n' "$attempt" "$max_attempts" >&2

    # Use the custom broker client directly to retain plain-text output.
    # stdin remains attached to the terminal.
    # Keep CLI diagnostics separate from assistant output, but retain both live.
    # Wait for the stderr logger before inspecting its file or starting a retry.
    # A background FIFO reader is waitable even with macOS Bash 3.2.
    if ! mkfifo "$diagnostic_pipe"; then
        printf '\nCould not capture CLI diagnostics. Logs: %s\n' "$run_dir" >&2
        exit 1
    fi
    tee "$diagnostic_file" < "$diagnostic_pipe" >&2 &
    diagnostic_pid=$!
    if codex-cli --broker --cwd "$project_root" \
        "${new_chat[@]}" \
        "${interrupt_args[@]}" \
        --state "$state_file" \
        --interactive false \
        --approval accept \
        --approval-command accept \
        --approval-file accept \
        --approval-permissions accept \
        --json false \
        --agentic-error-code false \
        --debug false \
        --interim true \
        --progress true \
        --timeout "$attempt_timeout" \
        --prompt "$attempt_prompt" 2> "$diagnostic_pipe" |
        tee "$output_file"
    then
        statuses=("${PIPESTATUS[@]}")
    else
        statuses=("${PIPESTATUS[@]}")
    fi

    rc=${statuses[0]}
    log_rc=${statuses[1]}
    diagnostic_rc=0
    wait "$diagnostic_pid" || diagnostic_rc=$?
    rm -f "$diagnostic_pipe"
    # Apply interruption only to the next call, never to ordinary retries.
    interrupt_args=()
    save_resume_pointer || exit 1

    if [ "$log_rc" -ne 0 ] || [ "$diagnostic_rc" -ne 0 ]; then
        printf '\nCould not save output. Logs: %s\n' "$run_dir" >&2
        if [ "$log_rc" -ne 0 ]; then exit "$log_rc"; fi
        exit "$diagnostic_rc"
    fi

    # Recover once from the broker's exact active-turn refusal, using the same
    # saved chat and unconsumed prompt. Never create a replacement chat or loop
    # on an interruption that fails to clear the active turn.
    if [ "$rc" -eq 2 ] && awk '
        { sub(/\r$/, "") }
        /^codex-cli: thread has active turn [^[:space:],]+(, [^[:space:],]+)*; use --interrupt-pending$/ { active = 1 }
        END { exit !active }
    ' "$diagnostic_file"; then
        if [ "$active_recovery_attempted" = false ] &&
           [ -s "$state_file" ] && [ "$attempt" -lt "$max_attempts" ]; then
            active_recovery_attempted=true
            interrupt_args=(--interrupt-pending)
            new_chat=()
            printf '\nRecovering the active turn with --interrupt-pending in the same saved chat...\n' >&2
            continue
        fi
        printf '\nCannot automatically recover the active turn: recovery already attempted, saved state unavailable, or attempt limit reached.\n' >&2
        printf 'Logs and saved state are retained in: %s\n' "$run_dir" >&2
        exit "$rc"
    fi

    # This is the broker's definitive missing-thread diagnostic, not a generic
    # exit-2 failure or text quoted by the assistant. Never replace the chat here.
    if [ "$rc" -ne 0 ] && awk '
        { sub(/\r$/, "") }
        /^codex-cli: thread not found in this broker instance: .+; use --new$/ { missing = 1 }
        END { exit !missing }
    ' "$diagnostic_file"; then
        printf '\nSaved chat is unavailable; stopping without retrying (exit %s).\n' "$rc" >&2
        printf 'Logs and saved state are retained in: %s\n' "$run_dir" >&2
        printf 'After restoring access to the saved chat, resume this exact run.\n' >&2
        print_resume
        printf 'To deliberately start a replacement without --continue, review and reapply the instructions in %s first:\n  bash %q --project-dir %q --sprint %q\n' \
            "$run_dir/prompt.txt" "$launcher_root/bin/sprint-finalize.sh" "$project_root" "$sprint" >&2
        exit "$rc"
    fi

    if [ "$rc" -eq 75 ]; then
        printf '\nThe broker is busy. Logs: %s\n' "$log_dir" >&2
        exit "$rc"
    fi

    # Extract the final answer, excluding earlier progress messages.
    awk '
        {
            sub(/\r$/, "")
        }
        /^Sprint result:[[:space:]]*$/ {
            answer = ""
            found = 1
        }
        found {
            answer = answer $0 ORS
        }
        END {
            if (found) printf "%s", answer
        }
    ' "$output_file" > "$answer_file"

    final_line=$(awk '
        NF {
            sub(/\r$/, "")
            last = $0
        }
        END {
            print last
        }
    ' "$answer_file")

    if [ "$rc" -eq 0 ] &&
       [ "$final_line" = "Sprint status: COMPLETE" ]; then
        printf '\nSprint %s completed. Logs: %s\n' \
            "$sprint" "$run_dir" >&2
        exit 0
    fi

    printf '\nLast answer (process exit %s):\n\n' "$rc" >&2

    if [ -s "$answer_file" ]; then
        cat "$answer_file" >&2
    elif [ -s "$output_file" ]; then
        printf 'No marked final answer received. Last assistant output:\n' >&2
        tail -n 40 "$output_file" >&2
    else
        printf 'No assistant answer received; see terminal diagnostics.\n' >&2
    fi

    if [ "$rc" -eq 0 ] && [ "$final_line" = "Sprint status: INCOMPLETE" ] &&
       awk '/^Sprint retry: STOP$/ { stop = 1 } END { exit !stop }' "$answer_file"; then
        printf '\nSprint %s needs operator action. Logs: %s\n' "$sprint" "$log_dir" >&2
        exit 1
    fi

    # Do not retry after interruption.
    case "$rc" in
        130|143)
            printf '\nInterrupted. Logs: %s\n' "$run_dir" >&2
            print_resume
            exit "$rc"
            ;;
    esac

    if [ -n "$deadline" ] && [ "$SECONDS" -ge "$invocation_time_limit" ]; then
        stop_at_time_limit
    fi

    if [ "$attempt" -ge "$max_attempts" ]; then
        break
    fi

    # Resume the same chat once its saved state exists.
    if [ -s "$state_file" ]; then
        new_chat=()
        printf '\nRetrying in the same chat...\n' >&2
    else
        printf '\nRetrying startup without a saved chat...\n' >&2
    fi

    next_prompt=${retry_template//'${sprint}'/"$sprint"}
    next_prompt=${next_prompt//'${rc}'/"$rc"}
    next_prompt=${next_prompt//'${prompt}'/"$prompt"}

done

printf '\nStopped after %s unsuccessful attempts. Logs: %s\n' \
    "$max_attempts" "$run_dir" >&2
exit 1
