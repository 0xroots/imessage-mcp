# Roots Local Messages Bridge

Work with iMessage and SMS conversations from the Messages app on your Mac: find a text, catch up on a chat, read a photo or PDF someone sent, and send a reply after you approve it. It does not need Full Disk Access.

The plugin connects Claude to the free, open-source iMessage MCP app for macOS. The app does the reading and sending. The plugin contains the local connection and one skill that explains how to use it safely.

## What you can ask

- "What did I miss in the family group chat since Friday?"
- "Find the text with the new office address."
- "Summarize my conversation with the contractor and list what I still owe them."
- "Read the PDF from that chat and tell me the due date."
- "Draft a reply and send it once I approve."

## What it can do

- List the chats you allowed, including group names and members
- Read messages in one chat, page by page
- Search message text with direction and date filters
- Show messages since a date
- Read one photo or PDF at a time, while the switch for it is on in the app
- Send one message to a phone number, after you confirm the recipient and text on screen

## Install the plugin

```text
/plugin install roots-local-messages-bridge --marketplace 0xroots/imessage-mcp
```

## Before you start

You need a Mac with macOS 13 or later and the iMessage MCP app. Get the signed and notarized app from the [latest release](https://github.com/0xroots/imessage-mcp/releases/latest), or use Homebrew:

```bash
brew install --cask 0xroots/tap/imessage-mcp
```

1. Open the app, click **Allow Messages folder** and select `~/Library/Messages`. Access is read-only.
2. Click **Start AI bridge** and choose how long it runs and how many messages it may share.
3. Ask Claude about your messages. The app asks you to approve the connection for a selected chat or for all chats.

## Privacy

The app runs in the macOS sandbox, has no network access and keeps no copy of your messages. What you approve is passed to Claude so it can answer you, so share only the chats you need. You can stop access at any time with one click. See the [privacy policy](https://github.com/0xroots/imessage-mcp/blob/main/PRIVACY.md) and the [security notes](https://github.com/0xroots/imessage-mcp/blob/main/SECURITY.md).

## Limits

- Works on a Mac only. It does not run on iPhone, Windows or Linux.
- Video and audio attachments are not read.
- Some older message formats cannot be decoded and are marked as unsupported.
- The app cannot confirm that a sent message was delivered.

An independent open-source project, not affiliated with Apple. iMessage is a trademark of Apple Inc.
