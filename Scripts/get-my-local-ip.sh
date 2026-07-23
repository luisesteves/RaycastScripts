#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Get My Local IP
# @raycast.mode compact

# Optional parameters:
# @raycast.icon 🤖

# Documentation:
# @raycast.author luis_esteves
# @raycast.authorURL https://raycast.com/luis_esteves

ipconfig getifaddr en0 || ipconfig getifaddr en1



