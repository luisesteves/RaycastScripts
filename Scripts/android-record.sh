#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title android record
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🤖

# Documentation:
# @raycast.author luis_esteves
# @raycast.authorURL https://raycast.com/luis_esteves

nohup scrcpy >/dev/null 2>&1 &
disown
