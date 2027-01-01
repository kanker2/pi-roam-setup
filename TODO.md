# TODO

- Idea: a data plugin with a server part, which reads the conversation and serves short rows. `session.tree` and `session.outline` would depend on it (`requires`). Now each one reads the conversation itself.
- `session.tree`: `dev` has 12 commits that are not pushed, because of a temporary timer. When the user agrees: read the new times, revert `c5d4026`, then `70ef8cc`, delete `~/.cache/pi-roam-tree-times*`, apply and push `dev`. Until then, do not merge the local `dev` into `main`. The screenshots in `docs/` show the old colours: replace them too.
