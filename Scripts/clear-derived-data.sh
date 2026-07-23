#!/usr/bin/env bash

set -euo pipefail

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title clear derived data
# @raycast.mode fullOutput

# Optional parameters:
# @raycast.icon 🤖

# Documentation:
# @raycast.author luis_esteves
# @raycast.authorURL https://raycast.com/luis_esteves


DERIVED_DATA_DIR="$HOME/Library/Developer/Xcode/DerivedData"

if [[ -d "$DERIVED_DATA_DIR" ]]; then
	LOG_FILE="/tmp/clear-derived-data-$(date +%Y%m%d-%H%M%S).log"

	# Launch removal in a detached process so Raycast can exit without canceling it.
	nohup bash -c '
		target="$1"
		if rm -rf -- "$target"; then
			osascript -e "display notification \"DerivedData cleanup finished\" with title \"clear derived data\""
		else
			osascript -e "display notification \"DerivedData cleanup failed. Check the log file.\" with title \"clear derived data\""
			exit 1
		fi
	' _ "$DERIVED_DATA_DIR" >"$LOG_FILE" 2>&1 < /dev/null &
	PID=$!
	disown "$PID" 2>/dev/null || true

	echo "Started background cleanup (PID: $PID)"
	echo "Target: $DERIVED_DATA_DIR"
	echo "Log: $LOG_FILE"
else
	echo "Directory not found: $DERIVED_DATA_DIR"
fi
