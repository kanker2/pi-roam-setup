---
name: install-pi-roam-plugins
description: Install or update the plugins of this setup (karce.homepage, session.side-chat, session.alerts, session.tags, session.tree) on the Pi Roam server of this machine. Use when the user asks to install, replicate or update the plugins of pi-roam-setup.
---

# Install the plugins

Clone each repository and install its folder. Do not install these plugins with `git:` sources:

- `pi-roam-alerts` has its plugin in `plugin/`, and Pi Roam refuses the repository root.
- `git:` installs of `pi-roam-homepage` failed at random (`staging it failed`, `ENOTEMPTY` in the log).

Do not run `pi-roam restart` or `pi-roam stop`: that stops your own session. An installation does not need a restart.

## Before you start

1. Make sure that your tools run on the machine of the Pi Roam server: `pi-roam status` must say `running`. If the server is not the default one, add `--pi <name>` or `--dir <path>` to each `pi-roam` command, also in the script below. `plugin check` is the exception: it does not accept them.
2. Make sure that the version is 1.10.0 or later.
3. Run `pi-roam plugin list`. If one of the five plugins is already on, do not install it again. If a different plugin does the same work (for example `vantuh.tags`), ask the user before you remove it.
4. Plugins run code on the server. Tell the user what you will install, unless they already asked for all five.

## Install

Run this from the root of this repository. Leave out the plugins that are already installed.

```sh
mkdir -p plugins-src
for entry in \
	pi-roam-homepage \
	pi-roam-side-chat \
	pi-roam-alerts/plugin \
	pi-roam-session-tags \
	pi-roam-session-navigation
do
	repo=${entry%%/*}
	[ -e "plugins-src/$repo" ] || git clone "https://github.com/kanker2/$repo.git" "plugins-src/$repo" || continue
	pi-roam plugin check "$PWD/plugins-src/$entry"
	pi-roam plugin install "$PWD/plugins-src/$entry" --yes || echo "FAILED: $entry"
done
```

The warnings of `plugin check` are known and do not prevent the installation; an error does.

`plugins-src/` is not in git. Keep it: Pi Roam loads the plugins from there. `karce.homepage` also shows the `TODO.md` files that it finds there.

## Verify

Run `pi-roam plugin list`. All five names must be `on`, without an error. If an installation failed, read the end of the log (`pi-roam paths` prints its path) and report the exact error. Do not try to repair the plugin without the approval of the user.

Then tell the user:

- Reload the page.
- Turn on the alerts on each device: **Your settings → Alerts → Turn on**.
- The skill `configure-pi-roam-shortcuts` configures the shortcuts.

## Update

Run `git -C plugins-src/<repository> pull --ff-only` for each clone, then `pi-roam apply`.
