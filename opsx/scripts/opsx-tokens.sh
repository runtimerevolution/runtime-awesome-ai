#!/usr/bin/env bash
# Token usage tracker for opsx commands.
# Snapshots JSONL line position at phase boundaries, counts tokens in between.
#
# Usage:
#   opsx-tokens.sh reset                  — clear all tracking (call at command start)
#   opsx-tokens.sh start <phase>          — mark start of a phase
#   opsx-tokens.sh end <phase>            — count tokens since start, append to phases.log
#   opsx-tokens.sh report                 — print summary table

set -euo pipefail

TRACKING_DIR="/tmp/opsx-tokens"

# Derive the Claude project JSONL directory from the current working directory.
# Claude stores session JSONL files at ~/.claude/projects/<path-with-slashes-as-dashes>/
_PROJECT_PATH=$(pwd | sed 's|/|-|g')
JSONL_DIR="$HOME/.claude/projects/${_PROJECT_PATH}"

get_session_file() {
    ls -t "$JSONL_DIR"/*.jsonl 2>/dev/null | head -1
}

get_line_count() {
    local file="${1:-}"
    [ -z "$file" ] && echo "0" && return
    wc -l < "$file" 2>/dev/null || echo "0"
}

count_tokens_from() {
    local file="${1:-}"
    local from_line="${2:-0}"
    [ -z "$file" ] && echo "0 0 0 0" && return

    tail -n "+$((from_line + 1))" "$file" 2>/dev/null | python3 -c "
import sys, json
i, cc, cr, o = 0, 0, 0, 0
for line in sys.stdin:
    line = line.strip()
    if not line: continue
    try:
        u = json.loads(line).get('message', {}).get('usage') or {}
        i  += u.get('input_tokens', 0)
        cc += u.get('cache_creation_input_tokens', 0)
        cr += u.get('cache_read_input_tokens', 0)
        o  += u.get('output_tokens', 0)
    except: pass
print(i, cc, cr, o)
"
}

fmt_num() { printf "%'.0f" "${1:-0}" 2>/dev/null || echo "${1:-0}"; }

cmd="${1:-}"
phase="${2:-}"

mkdir -p "$TRACKING_DIR"

case "$cmd" in
    reset)
        rm -f "$TRACKING_DIR"/*.start "$TRACKING_DIR/phases.log" "$TRACKING_DIR"/*-counter
        ;;

    start)
        session_file=$(get_session_file)
        line_count=$(get_line_count "$session_file")

        # Auto-increment if this phase name was already used
        counter_file="$TRACKING_DIR/${phase}-counter"
        count=$(( $(cat "$counter_file" 2>/dev/null || echo 0) + 1 ))
        echo "$count" > "$counter_file"

        phase_key="${phase}"
        [ "$count" -gt 1 ] && phase_key="${phase}-${count}"

        echo "$line_count"      > "$TRACKING_DIR/${phase_key}.start"
        echo "${session_file:-}" >> "$TRACKING_DIR/${phase_key}.start"
        echo "$phase_key"        > "$TRACKING_DIR/${phase}-last"
        ;;

    end)
        last_key_file="$TRACKING_DIR/${phase}-last"
        if [ ! -f "$last_key_file" ]; then
            echo "Warning: no start marker for '$phase'" >&2; exit 0
        fi
        phase_key=$(cat "$last_key_file")
        start_file="$TRACKING_DIR/${phase_key}.start"

        if [ ! -f "$start_file" ]; then
            echo "Warning: start file missing for '$phase_key'" >&2; exit 0
        fi

        from_line=$(head -1 "$start_file")
        session_file=$(get_session_file)

        tokens=$(count_tokens_from "$session_file" "$from_line")
        read -r i cc cr o <<< "$tokens"
        total=$(( i + cc + cr + o ))

        echo "${phase_key}|${i}|${cc}|${cr}|${o}|${total}" >> "$TRACKING_DIR/phases.log"
        ;;

    report)
        echo ""
        echo "## Token Usage"
        echo ""

        if [ ! -f "$TRACKING_DIR/phases.log" ] || [ ! -s "$TRACKING_DIR/phases.log" ]; then
            echo "No token tracking data available."
            exit 0
        fi

        printf "%-20s %10s %12s %12s %8s %10s\n" \
            "Phase" "Input" "Cache Write" "Cache Read" "Output" "Total"
        printf "%-20s %10s %12s %12s %8s %10s\n" \
            "--------------------" "----------" "------------" "------------" "--------" "----------"

        gi=0; gcc=0; gcr=0; go=0; gt=0

        while IFS='|' read -r p i cc cr o t; do
            printf "%-20s %10s %12s %12s %8s %10s\n" \
                "$p" "$(fmt_num "$i")" "$(fmt_num "$cc")" "$(fmt_num "$cr")" "$(fmt_num "$o")" "$(fmt_num "$t")"
            gi=$(( gi + i )); gcc=$(( gcc + cc )); gcr=$(( gcr + cr ))
            go=$(( go + o )); gt=$(( gt + t ))
        done < "$TRACKING_DIR/phases.log"

        printf "%-20s %10s %12s %12s %8s %10s\n" \
            "--------------------" "----------" "------------" "------------" "--------" "----------"
        printf "%-20s %10s %12s %12s %8s %10s\n" \
            "TOTAL" "$(fmt_num "$gi")" "$(fmt_num "$gcc")" "$(fmt_num "$gcr")" "$(fmt_num "$go")" "$(fmt_num "$gt")"
        echo ""
        ;;

    *)
        echo "Usage: opsx-tokens.sh <reset|start|end|report> [phase]" >&2
        exit 1
        ;;
esac
