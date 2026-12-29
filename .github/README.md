# dotfiles

This repo's work tree is `$HOME`. It is public, so private files are gitignored and kept in 1Password.

## Private files

| File | 1Password document | Contents |
|---|---|---|
| `~/.ssh/config.local` | `SSH config.local` | private SSH hosts, included by `~/.ssh/config` |
| `~/.localrc` | `localrc` | per-machine shell setup, sourced by `~/.bashrc` (written for macOS) |

`~/.secrets`, SSH keys and other credentials are not in either document.

### Restore on a new machine

Install the [1Password CLI](https://developer.1password.com/docs/cli/get-started/) (`brew install --cask 1password-cli` on a Mac). In the 1Password app, turn on Settings > Developer > Integrate with 1Password CLI. Then:

```bash
mkdir -p -m 700 ~/.ssh ~/.ssh/cm ~/.ssh/control
op document get "SSH config.local" --out-file ~/.ssh/config.local
op document get "localrc" --out-file ~/.localrc
```

`op` writes the files readable only by you, and asks before overwriting an existing file.
The `cm` and `control` folders hold shared SSH connections.

### Save changes back

The 1Password copies do not update themselves. After editing a file:

```bash
op document edit "SSH config.local" ~/.ssh/config.local
op document edit "localrc" ~/.localrc
```

## Tracking files

Hide untracked files in each new clone:

```bash
git config --local status.showUntrackedFiles no
```

Add new dotfiles by name, not with `git add -A`. Use `git add -f` for a file inside an ignored folder.
