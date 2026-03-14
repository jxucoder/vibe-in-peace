# vibe-in-peace

Get Slack notifications when your Claude Code agent needs attention.

## Setup

1. Create a Slack app at https://api.slack.com/apps → "From scratch"
2. Go to **Incoming Webhooks** → toggle on → **Add New Webhook to Workspace**
3. Pick your DM (or a channel) and copy the webhook URL
4. Export it:

```bash
export SLACK_WEBHOOK_URL="https://hooks.slack.com/services/T.../B.../xxx"
```

5. Add the Claude Code hook — run `/hooks` in Claude Code, or add to `~/.claude/settings.json`:

```json
{
  "hooks": {
    "Notification": [
      {
        "matcher": "",
        "hooks": [
          {
            "type": "command",
            "command": "/path/to/vibe-in-peace/notify.sh 'Claude Code needs your attention!'"
          }
        ]
      }
    ]
  }
}
```

6. Test it:

```bash
./notify.sh "Hello from vibe-in-peace!"
```

That's it. You'll get a Slack DM whenever Claude Code wants your input.
