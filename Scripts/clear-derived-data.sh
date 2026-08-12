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
DERIVED_DATA_CLEANUP_STATE_FILE="/tmp/derived-data-cleanup.state"

set_cleanup_state() {
	local in_progress="$1"
	printf 'DERIVED_DATA_CLEANUP_IN_PROGRESS=%s\n' "$in_progress" > "$DERIVED_DATA_CLEANUP_STATE_FILE"
}

if [[ -d "$DERIVED_DATA_DIR" ]]; then
	set_cleanup_state true
	LOG_FILE="/tmp/clear-derived-data-$(date +%Y%m%d-%H%M%S).log"

	# Launch removal in a detached process so Raycast can exit without canceling it.
	nohup bash -c '
		target="$1"
		state_file="$2"
		if rm -rf -- "$target"; then
			printf "DERIVED_DATA_CLEANUP_IN_PROGRESS=false\n" > "$state_file"
			osascript -e "display notification \"DerivedData cleanup finished\" with title \"clear derived data\""
			echo "✅ DerivedData cleanup finished"
		else
			printf "DERIVED_DATA_CLEANUP_IN_PROGRESS=false\n" > "$state_file"
			osascript -e "display notification \"DerivedData cleanup failed. Check the log file.\" with title \"clear derived data\""
			exit 1
		fi
	' _ "$DERIVED_DATA_DIR" "$DERIVED_DATA_CLEANUP_STATE_FILE" >"$LOG_FILE" 2>&1 < /dev/null &
	PID=$!
	disown "$PID" 2>/dev/null || true

	echo "Started background cleanup (PID: $PID)"
	echo "Target: $DERIVED_DATA_DIR"
	echo "Log: $LOG_FILE"
else
	set_cleanup_state false
	echo "Directory not found: $DERIVED_DATA_DIR"
fi
