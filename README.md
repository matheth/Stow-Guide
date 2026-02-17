# Dotfiles (GNU Stow)

Personal configuration files managed with [GNU Stow](https://www.gnu.org/software/stow/) for symlinking into `$HOME`.

**New to Stow or dotfiles?** → **[STOW-BEGINNER-GUIDE.md](STOW-BEGINNER-GUIDE.md)** — step-by-step guide from installing Stow to understanding folders and running stow.

## Demo

|         Bash Demo         |           Zsh Demo           |
| :-----------------------: | :--------------------------: |
| ![](images/bash-demo.png) | ![](images/ohmyzsh-demo.png) |

---

## Quick start

### Prerequisites

- **GNU Stow** (Debian/Ubuntu: `sudo apt install stow`; macOS: `brew install stow`)

### One-time setup and link everything

From your home directory:

```bash
sudo apt install stow    # or: brew install stow
cd ~
rm -rf .dotfiles
git clone https://github.com/YOUR_GITHUB_USERNAME/.dotfiles.git
cd .dotfiles
```

Stow packages live in **`backups/stow/`**. Link all packages into `~`:

```bash
cd backups/stow
stow -nvSt ~ *           # preview only (-n = no changes)
# If the plan looks correct:
stow -vSt ~ *            # create symlinks
```

Optional cleanup before first stow (only if you have conflicting files):

```bash
rm -f ~/.bashrc          # if you want shell config from this repo
```

**Optional:** Change terminal cursor to I-beam: Terminal → right-click → Preferences → Cursor shape → I beam.

---

## How Stow works

Stow creates **symlinks** from the repo into your home directory. Each **package** is a folder under `backups/stow/` whose **contents** mirror the layout under `~`. Stow doesn’t link the package folder itself; it links the files and directories inside it.

Example: `backups/stow/shell/.zshrc` → `~/.zshrc`, `backups/stow/git/.gitconfig` → `~/.gitconfig`.

- [Video: How Stow works](https://www.youtube.com/watch?v=CFzEuBGPPPg)

---

## Stow packages in this repo

| Package      | Description |
| ------------ | ----------- |
| **shell**    | Shell config: `.zshrc`, `.bashrc`, `.profile`, `.bash_profile`, `.aliases`, `.functions`, `.bash_prompt`, Oh My Zsh theme (`afowler.zsh-theme`), `.git-repos-globally.txt` |
| **git**      | Git: `.gitconfig`, `.gitignore` |
| **vim**      | Vim: `.vimrc` |
| **ssh**      | SSH: `.ssh/config` |
| **input**    | Readline: `.inputrc` |
| **cursor**   | Cursor IDE: `~/.config/Cursor/User/settings.json`, `keybindings.json` |
| **terminator** | Terminator: `~/.config/terminator/config` |
| **bin**      | Scripts and binaries in `~/.local/bin`: `env` (adds `~/.local/bin` to PATH), `change-background`, **agent**, **cursor-agent** (Cursor CLI/agent launchers), **uv**, **uvx** (Python/uv package manager) |
| **backups**  | Extension lists and dconf/backup data (see Backup section); not meant to be “active” config, just stored here |
| **Templates**| Template files: `Templates/main.r`, `Templates/main.cpp` |

---

## Linking and unlinking

All commands are run from **`backups/stow`** with target **`~`**.

### Link (stow) packages

```bash
cd ~/.dotfiles/backups/stow
stow -nvSt ~ [package1] [package2] ...   # preview
stow -vSt ~ [package1] [package2] ...    # do it
```

- **`-n`** — dry run (preview; omit to apply).
- **`-v`** — verbose.
- **`-S`** — stow (create links).
- **`-t ~`** — target directory (home).

Examples:

```bash
stow -vSt ~ shell git vim          # link only shell, git, vim
stow -vSt ~ *                     # link every package
```

### Unlink (unstow) packages

```bash
cd ~/.dotfiles/backups/stow
stow -nvDt ~ [package1] [package2] ...   # preview
stow -vDt ~ [package1] [package2] ...    # remove links
```

- **`-D`** — unstow (remove links); **`-t ~`** same as above.

---

## Bin package (`~/.local/bin`)

The **bin** package populates `~/.local/bin` with:

- **env** — Ensures `~/.local/bin` is on `PATH` (source from shell config if needed).
- **change-background** — Script to change desktop background.
- **agent** / **cursor-agent** — Cursor CLI/agent launchers (invoke Cursor from the terminal).
- **uv** — [uv](https://github.com/astral-sh/uv) (fast Python package/venv manager).
- **uvx** — Run tools from PyPI via uv (`uvx <tool>`).

Ensure `~/.local/bin` is in your `PATH` (e.g. by using the **shell** package, which can use **env**, or by adding it in `.zshrc`/`.bashrc`).

---

## Backups and restore

Backup data and extension lists live under `backups/stow/backups/` and `backups/stow/backups/.backups/`. They are part of the **backups** stow package but are mainly for reference and restore, not for daily config.

### Keyboard shortcuts (dconf)

- [Full explanation](https://askubuntu.com/questions/682513/how-to-backup-restore-system-custom-keyboard-shortcuts#844907)

**Backup:**

```bash
dconf dump '/org/gnome/desktop/wm/keybindings/' > ~/.dotfiles/backups/stow/backups/.backups/keybindings.dconf
dconf dump '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/' > ~/.dotfiles/backups/stow/backups/.backups/custom-keybindings.dconf
```

**Restore:**

```bash
dconf load '/org/gnome/desktop/wm/keybindings/' < ~/.dotfiles/backups/stow/backups/.backups/keybindings.dconf
dconf load '/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/' < ~/.dotfiles/backups/stow/backups/.backups/custom-keybindings.dconf
```

### Installed software (Debian/Ubuntu)

- [Full explanation](https://www.nixtutor.com/linux/keep-a-backup-of-installed-packages/)

**Backup (package names only):**

```bash
dpkg --get-selections | awk '{ print $1 }' > ~/.dotfiles/backups/stow/backups/.backups/installed-software.log
```

**Restore:**

```bash
while read package; do sudo apt-get -y install "$package"; done < ~/.dotfiles/backups/stow/backups/.backups/installed-software.log
```

### System / GNOME (full dconf)

**Backup:**

```bash
dconf dump / > ~/.dotfiles/backups/stow/backups/.backups/full-backup
```

**Restore:**

```bash
dconf load / < ~/.dotfiles/backups/stow/backups/.backups/full-backup
```

- [Full explanation](https://www.addictivetips.com/ubuntu-linux-tips/back-up-the-gnome-shell-desktop-settings-linux/)

### Crontabs

- [Full explanation](https://blog.pythian.com/how-to-efficiently-backup-and-restore-crontab/)

**Backup:**

```bash
crontab -l > ~/.dotfiles/backups/periodic-backup/crontabs/.crontabs/crontab.save
```

**Restore:**

```bash
crontab -r
crontab ~/.dotfiles/backups/periodic-backup/crontabs/.crontabs/crontab.save
crontab -l
```

### VS Code / Cursor extensions and GNOME cursor

From repo root (`~/.dotfiles`):

1. **Restore VS Code extensions:**
   ```bash
   cat backups/stow/backups/vscode-extensions.txt | xargs -L 1 code --install-extension
   ```

2. **Restore Cursor extensions:**
   ```bash
   cat backups/stow/backups/cursor-extensions.txt | xargs -L 1 cursor --install-extension
   ```

3. **Restore GNOME cursor settings:**
   ```bash
   dconf load /org/gnome/desktop/interface/ < backups/stow/backups/gnome-cursor-settings.txt
   ```

---

## Zsh / Oh My Zsh

**Install Zsh and Oh My Zsh:**

```bash
sh -c "$(wget -O- https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

**Install Zsh autosuggestions:**

```bash
git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
```

Then stow the **shell** package so your `.zshrc` and theme are linked from this repo.

---

## Summary: key paths and commands

| What | Where / Command |
|------|------------------|
| Stow packages | `~/.dotfiles/backups/stow/` |
| Preview link | `cd ~/.dotfiles/backups/stow && stow -nvSt ~ *` |
| Link all | `cd ~/.dotfiles/backups/stow && stow -vSt ~ *` |
| Unlink all | `cd ~/.dotfiles/backups/stow && stow -vDt ~ *` |
| Link one | `cd ~/.dotfiles/backups/stow && stow -vSt ~ shell` |
