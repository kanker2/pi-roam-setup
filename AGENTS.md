# Context

Setup of Pi Roam (plugins and shortcuts). The original server is `karcehl`. Other servers clone this repository to copy the setup.

`DECISIONS.md` and `TODO.md` are about `karcehl`. On another server, their paths and tasks do not apply.

## How to act

- This repository is public. Do not write passwords, keys or private data in it.
- On a new server, use the skills in `.agents/skills`.
- Install only the plugin folder that the user asks for. Do not install a full repository of plugins.
- Run `pi-roam plugin check <folder>` before an installation.
- Do not run `pi-roam restart` or `pi-roam stop`: that stops your own session.
- When a plugin or a shortcut changes on `karcehl`, update `README.md`, `keybindings.json` and the skills.

## Structure

- `README.md`: the plugins, their repositories, and how to copy the setup.
- `AGENTS.md`: this file.
- `DECISIONS.md`: decisions, append only.
- `TODO.md`: open tasks.
- `keybindings.json`: the shortcuts.
- `.agents/skills/install-pi-roam-plugins/`: skill that installs the plugins.
- `.agents/skills/configure-pi-roam-shortcuts/`: skill that applies the shortcuts.
- `plugins-src/` (not in git): links to the plugin folders on `karcehl`, clones on other servers.

On `karcehl`, `~/Documents/pi-roam-setup` has links to `AGENTS.md`, `DECISIONS.md` and `TODO.md`, and its own `README.md` about that server.
