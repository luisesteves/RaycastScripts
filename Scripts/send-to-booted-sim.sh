#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Send to all booted simulators
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🤖
# @raycast.needsConfirmation false

# Documentation:
# @raycast.author luis_esteves
# @raycast.authorURL https://raycast.com/luis_esteves

set -euo pipefail

# Extract UDIDs for all booted devices.
booted_udids=$(xcrun simctl list devices booted | sed -nE 's/.*\(([0-9A-F-]{36})\) \(Booted\).*/\1/p')

if [[ -z "${booted_udids}" ]]; then
	echo "No booted simulators found."
	exit 1
fi

clipboard_content=$(pbpaste)
sent_count=0

while IFS= read -r udid; do
	[[ -z "${udid}" ]] && continue
	printf '%s' "${clipboard_content}" | xcrun simctl pbcopy "${udid}"
	sent_count=$((sent_count + 1))
done <<< "${booted_udids}"

echo "Sent clipboard to ${sent_count} booted simulator(s)."

