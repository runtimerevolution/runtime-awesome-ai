#!/usr/bin/env bash
# opsx-setup installer
#
# Usage:
#   ./install.sh                        — full install (all commands + schema + tokens)
#   ./install.sh --commands cso,benchmark  — install specific commands only
#   ./install.sh --no-schema            — skip openspec schema
#   ./install.sh --no-tokens            — skip token tracking script
#   ./install.sh --dry-run              — print what would be installed
#
# Run from inside your project directory.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(pwd)"

# Defaults
INSTALL_SCHEMA=true
INSTALL_TOKENS=true
INSTALL_COMMANDS="apply,archive,benchmark,cso,design,explore,propose,qa"
DRY_RUN=false

# Parse args
while [[ $# -gt 0 ]]; do
    case "$1" in
        --commands)     INSTALL_COMMANDS="$2"; shift 2 ;;
        --no-schema)    INSTALL_SCHEMA=false; shift ;;
        --no-tokens)    INSTALL_TOKENS=false; shift ;;
        --dry-run)      DRY_RUN=true; shift ;;
        *) echo "Unknown option: $1"; exit 1 ;;
    esac
done

install_file() {
    local src="$1"
    local dst="$2"
    if [ "$DRY_RUN" = true ]; then
        echo "  [dry-run] $src → $dst"
    else
        mkdir -p "$(dirname "$dst")"
        cp "$src" "$dst"
        echo "  ✓ $dst"
    fi
}

echo "opsx-setup installer"
echo "Project: $PROJECT_DIR"
echo ""

# Commands
echo "Commands:"
IFS=',' read -ra CMDS <<< "$INSTALL_COMMANDS"
for cmd in "${CMDS[@]}"; do
    cmd=$(echo "$cmd" | xargs)  # trim whitespace
    src="$SCRIPT_DIR/commands/${cmd}.md"
    if [ -f "$src" ]; then
        install_file "$src" "$PROJECT_DIR/.claude/commands/opsx/${cmd}.md"
    else
        echo "  ✗ Unknown command: $cmd (skipped)"
    fi
done
echo ""

# Schema
if [ "$INSTALL_SCHEMA" = true ]; then
    echo "OpenSpec schema:"
    install_file \
        "$SCRIPT_DIR/openspec/schemas/spec-driven-custom/schema.yaml" \
        "$PROJECT_DIR/openspec/schemas/spec-driven-custom/schema.yaml"
    for tpl in "$SCRIPT_DIR/openspec/schemas/spec-driven-custom/templates/"*.md; do
        tpl_name="$(basename "$tpl")"
        install_file "$tpl" "$PROJECT_DIR/openspec/schemas/spec-driven-custom/templates/$tpl_name"
    done
    echo ""
fi

# Token script
if [ "$INSTALL_TOKENS" = true ]; then
    echo "Token tracking:"
    install_file "$SCRIPT_DIR/scripts/opsx-tokens.sh" "$PROJECT_DIR/scripts/opsx-tokens.sh"
    if [ "$DRY_RUN" = false ]; then
        chmod +x "$PROJECT_DIR/scripts/opsx-tokens.sh"
    fi
    echo ""
fi

if [ "$DRY_RUN" = false ]; then
    echo "Done. Next steps:"
    echo "  1. Merge examples/settings.json hooks into your .claude/settings.json"
    echo "  2. Run: openspec init (if not already initialised)"
    echo "  3. Run: bd init (if not already initialised)"
    echo "  See README.md for full setup instructions."
fi
