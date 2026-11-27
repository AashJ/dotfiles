# Dotfiles

Personal macOS setup: Ghostty, Nushell, Neovim, tmux, Herdr, Rex, Atuin, zoxide, direnv, Nix, Bun, Tailscale, Arc, Google Chrome, Obsidian, Signal, Slack, Linear, 1Password, Rectangle, Caffeine, Raycast, OpenLogi, Spotifast, Claude, ChatGPT, AWS CLI, Codex CLI, and Claude Code CLI.

## Bootstrap

Install [Homebrew](https://brew.sh) and the Xcode Command Line Tools (`xcode-select --install`) first. Clone this repo wherever you want, then run from any shell:

```sh
bash ~/Developer/dotfiles/bootstrap.sh --dry-run
bash ~/Developer/dotfiles/bootstrap.sh
```

The script derives paths from its own location, trusts the two third-party tap packages (Bun and Spotifast), installs packages in `Brewfile` without upgrading existing packages, installs Nix with the [Determinate Systems installer](https://determinate.systems/nix-installer/) if it is missing, generates Atuin's Nushell integration, links configs, and installs TPM and both Herdr plugins. Existing configs are moved to timestamped backups; correct links are left alone. A directly installed Herdr binary is kept rather than adding a second Homebrew installation. Herdr Navigator needs Rust to build, which is included in the package list.

By default, the script registers Nushell in `/etc/shells`, sets it as your account login shell, applies macOS KeyRepeat=1 and InitialKeyRepeat=15, and moves Cmd+Space from Spotlight to Raycast (Spotlight's shortcut is disabled and Raycast's hotkey is set to Cmd+Space). Nix and shell setup can prompt for your password. Log out and back in to apply the keyboard settings.

Open a new terminal tab afterwards. Neovim installs its plugins on first launch; Mason installs configured language tools (Node/npm is included for oxfmt). To explicitly restore the Neovim lockfile, use `--sync-nvim`.

Options:

- `--dry-run`: show actions without modifying anything.
- `--links-only`: skip packages, Atuin generation, plugin installs, and shell/keyboard settings; useful after moving the repository. Requires dependencies and the Atuin init file to already exist.
- `--sync-nvim`: restore locked Neovim plugins headlessly, including plugin builds.
- `--skip-shell`: leave your account login shell unchanged.
- `--skip-key-repeat`: leave global keyboard settings unchanged.
- `--skip-raycast-hotkey`: keep Cmd+Space on Spotlight.

Default paths assume macOS's standard configuration locations with no custom XDG settings. No GitHub authentication, SSH keys, Atuin account credentials, or Tailscale logins are copied. Use `gh auth login --git-protocol ssh --web` separately on new machines, and open Tailscale from Applications to sign in.

## Navigation

- Nushell: Vi editing, Neovim as editor, Homebrew and `~/.local/bin` on PATH.
- Atuin: Ctrl+R opens search in Vim normal mode; `i` enters search text.
- Neovim/tmux/Herdr/Rex: Ctrl+h/j/k/l navigate splits first and then surrounding panes.
- Herdr: Ctrl+b prefix; prefix+/ opens Herdr Navigator; prefix+d detaches.
- tmux: Ctrl+b prefix; prefix+I installs TPM plugins.
- Rex: Ctrl+b prefix with Herdr's split/focus/resize bindings plus tmux's hjkl resize; prefix+Shift+R reloads config.

Rex has no Homebrew cask (the `rex` formula is an unrelated tool), so install Rex.app yourself; the bootstrap links only `~/.config/rex/init.lua`. Check it with `rex config check`.

Herdr plugins are installed from [paulbkim-dev/vim-herdr-navigation](https://github.com/paulbkim-dev/vim-herdr-navigation) at a pinned commit and [thanhdat77/herdr-navigator](https://github.com/thanhdat77/herdr-navigator) v0.3.3. Neovim's Herdr bridge lives in `lua/custom/navigation.lua` and uses no machine-specific plugin checkout paths.

Only Herdr's `config.toml` is linked on new machines: plugin registries, sessions, sockets, and logs remain local and are ignored by Git. If you already linked the whole Herdr directory, the bootstrap preserves it and ignores its runtime files; migrate it when Herdr is stopped if you want runtime data outside the repo.

Moving this repo breaks existing absolute symlinks until you rerun `bash /new/location/bootstrap.sh --links-only`. Backups remain beside the replaced files or links.

## Checks

```sh
nu --version
nvim --version
npm --version
tree-sitter --version
herdr plugin action list --plugin vim-herdr-navigation
herdr plugin action list --plugin herdr-navigator
```

Inside Neovim run `:checkhealth`, and test Ctrl+h/j/k/l in a split and at its outer edge. Run `bash tests/bootstrap.sh` to verify config backup, relinking, and dry-run behavior in a temporary target directory without changing your real configs.

## Desktop apps and coding CLIs

`Brewfile` includes Arc, Google Chrome, Obsidian, Signal, Slack, Linear, 1Password, Rectangle, Caffeine, Raycast, OpenLogi, Spotifast (from `crmne/tap`), Claude, ChatGPT, AWS CLI (`awscli`), Codex CLI (`codex`), and Claude Code CLI (`claude-code`, the stable channel). The bootstrap installs missing packages and does not upgrade existing ones. Sign into Arc, Google Chrome, Signal, Slack, Linear, 1Password, Spotifast, Claude, ChatGPT, Codex, and Claude Code separately after installation; run `aws configure` (or `aws configure sso`) to set up AWS credentials; finish Raycast's onboarding (if it asks for a hotkey, keep Cmd+Space); grant Rectangle Accessibility permission and OpenLogi any permissions it requests when prompted.
