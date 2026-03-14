#!/bin/bash
# Sends a Slack message via incoming webhook.
# Usage: ./notify.sh "Your message here"
#
# Setup:
#   1. Create a Slack app at https://api.slack.com/apps
#   2. Enable Incoming Webhooks
#   3. Add a webhook URL pointing to your DM or a channel
#   4. Set the SLACK_WEBHOOK_URL environment variable

WEBHOOK_URL="${SLACK_WEBHOOK_URL:?Set SLACK_WEBHOOK_URL environment variable}"
MESSAGE="${1:-Claude Code needs your attention!}"

curl -s -X POST -H 'Content-Type: application/json' \
  -d "{\"text\":\"$MESSAGE\"}" \
  "$WEBHOOK_URL" > /dev/null
