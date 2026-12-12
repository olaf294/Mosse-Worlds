# Changelog
This changelog documents all releases since v1.0.0.

# v1.x
## v1.5.2 — December 12, 2026
### Fixes
- Fixed version being at 1.4.0 / 1.5.0 



## v1.5.1 — December 08, 2026
### Fixes
- Fixed triggers being disabled when they should have been enabled



## v1.5.0 — December 07, 2026
### Additions 
- In `/trigger ds.send`, clicking "Done" now sends your message
- Remove dependency on a version integer, instead storing semver
- Add prefixing with :: in Discord to not sync
- Allow disabling DiscordSync triggers (more info [here](documentation.md#disabling-triggers))



### Fixes
- Incoming messages could be seen for a brief period in the playerlist header
- Command processing when no players are online works with MiniMessage parsing on again



## v1.4.0 — December 05, 2026
### Additions
- Notification for updates now shows every 3 successful reloads
- Added basic documentation
- Secure Token Storage (experimental)
	- To enable, run the following command: `/scoreboard players set .secure_token ds.config 1`



## v1.3 — November 20, 2026
### Additions
- Added automatic sending of messages
- New `/trigger ds.config` features



## v1.2.3 — November 15, 2026
### Fixes
- When syncing multiple messages, a small delay has been introduced (if MiniMessage parsing is enabled) to fix newest recent messages not being synced



## v1.2.2 — November 15, 2026
### Fixes
- Commands are no longer broken with no players online
	- As a side effect, MiniMessage will no longer be parsed when running a DiscordSync command
- Structured message processing



## v1.2.1 — November 07, 2026
### Additions
- Experimental update checker: Requests the Mosse Worlds repository
- Troubleshooting guide in `README.md` *(added after update)*

### Fixes
- Reduced responsiveness of DiscordSync in order to get more bandwith for `/trigger ds.send`



## v1.2.0 — November 06, 2026
### Additions
- Parse MiniMessage from incoming DiscordSync messages
- Option to choose between plain and MiniMessage
- Profile pictures and usernames show for synced messages

### Fixes
- Switch to webhook to change synced profile picture



## v1.1.1 — November 06, 2026
### Fixes
- Remove body immediately after sending message to not send any stray data twice
- Send outgoing Discord messages into in-game chat



## v1.1.0 — November 06, 2026
### Additions
- `/trigger ds.send` _(in-game command)_ sends a message from a written book into the Discord chat
- Mentions are disabled with this sent message



## v1.0.1 — October 29, 2026
### Additions
- **(*Permanent*)** Uninstall function

### Fixes
- Link in `!version` command will no longer be embedded
- Further `!version` tweaks



## v1.0.0 — October 28, 2026
### Additions
- `!version` command
- Events for "Pinned message", "New thread"
- Documentation in `README.md`
- New "lobby" message style

### Fixes
- Finally fix the leave message saying "joined" (yes that was a bug for multiple weeks)