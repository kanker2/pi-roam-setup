# pi-roam-setup

This repository copies my Pi Roam setup to another server: the plugins and the keyboard shortcuts.

## Plugins

| Plugin | Repository | Use | License |
|---|---|---|---|
| `karce.homepage` | [pi-roam-homepage](https://github.com/kanker2/pi-roam-homepage) | Home page with the projects, their sessions and their TODOs. | MIT |
| `session.side-chat` | [pi-roam-side-chat](https://github.com/kanker2/pi-roam-side-chat) | Side questions in a floating window. | MIT |
| `session.alerts` | [pi-roam-alerts](https://github.com/kanker2/pi-roam-alerts) (folder `plugin/`) | Web Push alerts. | MIT |
| `session.tags` | [pi-roam-session-tags](https://github.com/kanker2/pi-roam-session-tags) | Colour tags on sessions, shared by all users who can open the session. | MIT |
| `session.tree` | [pi-roam-session-navigation](https://github.com/kanker2/pi-roam-session-navigation) | Tree of the branches of a session. Buttons under each message of the chat continue from there or open a new session. Based on [Alexander01998/pi-roam-tree](https://github.com/Alexander01998/pi-roam-tree); tree layout, entry menu and new session from [PedroKlein/pi-roam-plugins `plugins/tree`](https://github.com/PedroKlein/pi-roam-plugins/tree/main/plugins/tree). | MIT |
| `session.tree-side-chat` | [pi-roam-tree-side-chat](https://github.com/kanker2/pi-roam-tree-side-chat) | Connects `session.tree` and `session.side-chat`: open a side chat from an entry of the tree, see your side chats on the entries of the tree where they started, and make a branch from a side chat. Needs both, and Pi Roam 1.12.0 or later. | MIT |
| `session.outline` | [pi-roam-session-outline](https://github.com/kanker2/pi-roam-session-outline) | One line per message of yours at the top right of the chat: hover or tap to read it, click or tap again to go to it. A dot marks the turns where the agent asked something, or that have a label. An orange line marks a turn where the conversation branches. Labels and branches need `session.tree`. Reduced from the Conversation Navigator of [jerrywu001/pi-roam-plugins](https://github.com/jerrywu001/pi-roam-plugins). | MIT |
| `badlogic.automation` | [pi-roam-automation](https://github.com/badlogic/pi-roam-automation) (third party, not changed) | Wakes the agent of a session on a timer or one time. Needs Pi Roam 1.11.0 or later. | MIT |
| `pedroklein.ask` | [pi-roam-plugins](https://github.com/kanker2/pi-roam-plugins/tree/fix/ask-selectable-text) (our fork of [PedroKlein/pi-roam-plugins](https://github.com/PedroKlein/pi-roam-plugins), folder `plugins/ask`; one fix, [pull request #92](https://github.com/PedroKlein/pi-roam-plugins/pull/92)) | Agents ask questions with a form in the chat. An option can have a picture and an explanation, in a panel beside the chat. | MIT |
| `model-provider.usage` | [pi-roam-usage](https://github.com/kanker2/pi-roam-usage) (our fork of [rcarmo/pi-roam-plugins](https://github.com/rcarmo/pi-roam-plugins), folder `plugins/subscriptions`) | Usage of each model provider in the sidebar: subscription windows (Anthropic, GitHub Copilot and more), prepaid balances, and what all sessions would cost at API list prices. | MIT |

Each repository credits its original, if there is one.

## Shortcuts

[`keybindings.json`](keybindings.json) contains the shortcuts. `mod` is Cmd on a Mac and Ctrl on other systems. The file sets the default keys for all users of the server. The keys that a user sets in their own settings have priority.

## Use on a new server

You need Pi Roam 1.12.0 or later, `git` and `npm`.

1. On the server, clone this repository:

   ```sh
   git clone https://github.com/kanker2/pi-roam-setup.git ~/repos/pi-roam-setup
   ```

2. In Pi Roam, start a session in that folder. The agent finds the two skills in `.agents/skills/`.
3. Ask the agent to install the plugins (skill `install-pi-roam-plugins`).
4. Ask the agent to configure the shortcuts (skill `configure-pi-roam-shortcuts`).
5. On each device that must receive alerts, go to **Your settings → Alerts → Turn on**.

On 2026-12-29, all ten plugins installed on an empty server with Pi Roam 1.12.0 (Linux), without an SSH key or a GitHub account.
