#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Send to booted simulator
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🤖
# @raycast.needsConfirmation false

# Documentation:
# @raycast.author luis_esteves
# @raycast.authorURL https://raycast.com/luis_esteves

pbpaste | xcrun simctl pbcopy booted

