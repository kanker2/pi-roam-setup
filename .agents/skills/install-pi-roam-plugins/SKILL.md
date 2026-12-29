---
name: install-pi-roam-plugins
description: Install or update the plugins of this setup (karce.homepage, session.side-chat, session.alerts, session.tags, session.tree, session.tree-side-chat, badlogic.automation, pedroklein.ask, session.outline, rcarmo.subscriptions) on the Pi Roam server of this machine. Use when the user asks to install, replicate or update the plugins of pi-roam-setup.
---

# Install the plugins

Clone each repository and install its folder. Do not use `git:` sources, except for `pi-roam-tree-side-chat`:

- `pi-roam-alerts` has its plugin in `plugin/`, and Pi Roam refuses the repository root.
- `pi-roam-tree-side-chat` has npm dependencies. Pi Roam installs them for a `git:` source, but not for a folder.
- `git:` installs of `pi-roam-homepage` failed at random (`staging it failed`, `ENOTEMPTY` in the log).

Do not run `pi-roam restart` or `pi-roam stop`: that stops your own session. An installation does not need a restart.

## Before you start

1. Make sure that your tools run on the machine of the Pi Roam server: `pi-roam status` must say `running`. If the server is not the default one, add `--pi <name>` or `--dir <path>` to each `pi-roam` command, also in the script below. `plugin check` is the exception: it does not accept them.
2. Make sure that the version is 1.12.0 or later. `session.tree-side-chat` needs it. On an older version, update Pi Roam or leave that plugin out.
3. Run `pi-roam plugin list`. If one of the ten plugins is already on, do not install it again. If a different plugin does the same work (for example `vantuh.tags`), ask the user before you remove it.
4. If `wuchao.conversation-nav` is installed, `session.outline` replaces it. Tell the user that its bookmarks, search, shortcuts, prompt history and backgrounds go away, then remove it first, so that both are never on: `pi-roam plugin remove <its folder>`.
5. Plugins run code on the server. Tell the user what you will install, unless they already asked for all ten.

## Install

Run this from the root of this repository. Leave out the plugins that are already installed.

```sh
mkdir -p plugins-src
for entry in \
	pi-roam-homepage \
	pi-roam-side-chat \
	pi-roam-alerts/plugin \
	pi-roam-session-tags \
	pi-roam-session-navigation \
	pi-roam-session-outline
do
	repo=${entry%%/*}
	[ -e "plugins-src/$repo" ] || git clone "https://github.com/kanker2/$repo.git" "plugins-src/$repo" || continue
	pi-roam plugin check "$PWD/plugins-src/$entry"
	pi-roam plugin install "$PWD/plugins-src/$entry" --yes || echo "FAILED: $entry"
done
```

Then install `session.tree-side-chat`. It connects `session.tree` and `session.side-chat`, and needs both. The server must have `npm` in its `PATH`, and access to github.com and the npm registry:

```sh
pi-roam plugin install git:github.com/kanker2/pi-roam-tree-side-chat --yes
```

The warnings of `plugin check` are known and do not prevent the installation; an error does.

`badlogic.automation` is third-party code and needs Pi Roam 1.11.0 or later. Install the reviewed commit `c670285`:

```sh
git clone https://github.com/badlogic/pi-roam-automation.git plugins-src/pi-roam-automation
git -C plugins-src/pi-roam-automation checkout -q c670285
pi-roam plugin check "$PWD/plugins-src/pi-roam-automation"
pi-roam plugin install "$PWD/plugins-src/pi-roam-automation" --yes
```

`pedroklein.ask` is third-party code in a repository with many plugins. Install only the folder `plugins/ask`, at the reviewed commit `34b313e`:

```sh
git clone https://github.com/PedroKlein/pi-roam-plugins.git plugins-src/pi-roam-plugins-pedroklein
git -C plugins-src/pi-roam-plugins-pedroklein checkout -q 34b313e
pi-roam plugin check "$PWD/plugins-src/pi-roam-plugins-pedroklein/plugins/ask"
pi-roam plugin install "$PWD/plugins-src/pi-roam-plugins-pedroklein/plugins/ask" --yes
```

`rcarmo.subscriptions` is third-party code. It reads the provider credentials on the server, and it sends each one only to the usage API of its provider. Its folder imports `../../shared`, which Pi Roam refuses. Do not install the whole repository: build one folder at the reviewed commit `b0916c1`, then turn the plugin on (it is off by default):

```sh
git clone https://github.com/rcarmo/pi-roam-plugins.git plugins-src/pi-roam-plugins-rcarmo
git -C plugins-src/pi-roam-plugins-rcarmo checkout -q b0916c1
.agents/skills/install-pi-roam-plugins/build-subscriptions.sh plugins-src/pi-roam-plugins-rcarmo "$PWD/plugins-src/pi-roam-subscriptions"
pi-roam plugin check "$PWD/plugins-src/pi-roam-subscriptions"
pi-roam plugin install "$PWD/plugins-src/pi-roam-subscriptions" --yes
pi-roam plugin on rcarmo.subscriptions
```

The script also applies our patch `api-cost.patch`: the sidebar shows what all stored sessions would cost at API list prices. It reads the session databases of Pi Roam. If the patch does not apply to a new commit, tell the user.

`plugins-src/` is not in git. Keep it: Pi Roam loads the other plugins from there.

## Verify

Run `pi-roam plugin list`. All ten names must be `on`, without an error. If an installation failed, read the end of the log (`pi-roam paths` prints its path) and report the exact error. Do not try to repair the plugin without the approval of the user.

Then tell the user:

- Reload the page.
- Turn on the alerts on each device: **Your settings → Alerts → Turn on**.
- The skill `configure-pi-roam-shortcuts` configures the shortcuts.

## Update

1. Run `git -C plugins-src/<repository> pull --ff-only` for each `kanker2` clone.
2. Run `pi-roam plugin update git:github.com/kanker2/pi-roam-tree-side-chat`. It uses fixed versions of the contracts of `session.tree` and `session.side-chat`: update the three together.
3. `pi-roam-automation`, `pi-roam-plugins-pedroklein` and `pi-roam-plugins-rcarmo` stay at their reviewed commits. To update one, run `git fetch`, review the new commits, and check out the new commit only with the approval of the user. After a new commit of `pi-roam-plugins-rcarmo`, delete `plugins-src/pi-roam-subscriptions` and build it again.
4. Run `pi-roam apply`, then the steps of "Verify".
