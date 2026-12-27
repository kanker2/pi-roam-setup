---
name: configure-pi-roam-shortcuts
description: Apply the keyboard shortcuts of this setup (keybindings.json) to the Pi Roam server of this machine, for all its users. Use when the user asks to configure, import or replicate the shortcuts or keybindings of pi-roam-setup.
---

# Configure the shortcuts

The source is `keybindings.json` at the root of this repository. The target is `keybindings.json` in the config folder of the server. It sets the default keys of **all** users; the keys that a user sets in their own settings have priority. Pi Roam reads the file live: do not restart.

1. Make sure that your tools run on the machine of the server. Run `pi-roam paths`: the target folder is the `config` line. If the server is not the default one, add `--pi <name>` or `--dir <path>` to each `pi-roam` command.
2. If the target file does not exist, copy the source there.
3. If the target file exists, do not overwrite it:
   1. Make a copy beside it: `keybindings.json.bak-<date and time>`.
   2. Add each command that the target does not have.
   3. If a command is in both files with different values, show the two values to the user and ask which one to keep.
   4. Keep all other entries and comments. The file is JSONC.
4. Run `pi-roam config check`. The `keybindings.json` section must say `read`, with no skipped entries. If there is a problem, correct it or put the copy back.
5. Tell the user what changed.

The commands `session.side-chat.ask` and `session.tree.open` work only when their plugins are installed (skill `install-pi-roam-plugins`). Without them, Pi Roam ignores these two entries.

If a key does nothing, it is possible that the browser or the operating system uses it first (for example `mod+n` in a browser tab).
