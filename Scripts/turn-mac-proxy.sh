#!/bin/bash

# Required parameters:
# @raycast.schemaVersion 1
# @raycast.title Switch mac proxy state
# @raycast.mode silent

# Optional parameters:
# @raycast.icon 🤖

# Documentation:
# @raycast.author luis_esteves
# @raycast.authorURL https://raycast.com/luis_esteves

PROXY_STATUS=$(networksetup -getwebproxy Wi-Fi | grep "^Enabled" | awk '{ print $2 }')
SECURE_PROXY_STATUS=$(networksetup -getsecurewebproxy Wi-Fi | grep "^Enabled" | awk '{ print $2 }')

if [ "$SECURE_PROXY_STATUS" == "No" ] && [ "$PROXY_STATUS" == "No" ]; then
	/usr/bin/osascript -e 'do shell script "/usr/sbin/networksetup -setsecurewebproxy Wi-Fi localhost 8888" user name "admin.luis.esteves" password "fui surfar a azurara" with administrator privileges'
	/usr/bin/osascript -e 'do shell script "/usr/sbin/networksetup -setwebproxy Wi-Fi localhost 8888" user name "admin.luis.esteves" password "fui surfar a azurara" with administrator privileges'
	echo "🔴 Proxy enabled"
elif [ "$SECURE_PROXY_STATUS" == "Yes" ] && [ "$PROXY_STATUS" == "Yes" ]; then
	/usr/bin/osascript -e 'do shell script "/usr/sbin/networksetup -setsecurewebproxystate Wi-Fi off" user name "admin.luis.esteves" password "fui surfar a azurara" with administrator privileges'
	/usr/bin/osascript -e 'do shell script "/usr/sbin/networksetup -setwebproxystate Wi-Fi off" user name "admin.luis.esteves" password "fui surfar a azurara" with administrator privileges'
	echo "⏹️ Proxy disabled"
fi

