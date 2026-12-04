#!/bin/bash
# Run a Fiji/ImageJ macro headless.
# Usage: run-fiji.sh <absolute-macro-path> [argument-string]
# The macro receives the argument string through getArgument().
set -u
FIJI="$HOME/workspace/fiji-lab/Fiji/fiji-linux-x64"
MACRO="${1:?usage: run-fiji.sh <macro> [args]}"
ARGS="${2:-}"
timeout 600 "$FIJI" --headless -macro "$MACRO" "$ARGS"
