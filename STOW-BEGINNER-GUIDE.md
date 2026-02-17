# Complete beginner’s guide: Dotfiles with GNU Stow

This guide explains everything from installing Stow to understanding this repo’s folders and actually linking your dotfiles. No prior experience with Stow or symlinks is assumed.

---

## Table of contents

1. [What are dotfiles and why use Stow?](#1-what-are-dotfiles-and-why-use-stow)
2. [What is a symlink?](#2-what-is-a-symlink)
3. [Installing GNU Stow](#3-installing-gnu-stow)
4. [Where things live in this repo](#4-where-things-live-in-this-repo)
5. [How the folder structure becomes your home directory](#5-how-the-folder-structure-becomes-your-home-directory)
6. [Step-by-step: linking your dotfiles (stowing)](#6-step-by-step-linking-your-dotfiles-stowing)
7. [Unlinking (unstowing)](#7-unlinking-unstowing)
8. [Linking only some packages](#8-linking-only-some-packages)
9. [Common issues and fixes](#9-common-issues-and-fixes)
10. [Browser profiles (Firefox / Chrome) for workflow functions](#10-browser-profiles-firefox--chrome-for-workflow-functions)
11. [Quick reference](#11-quick-reference)

---

## 1. What are dotfiles and why use Stow?

**Dotfiles** are configuration files whose names usually start with a dot (e.g. `.zshrc`, `.gitconfig`). They live in your **home directory** (`~` or `/home/yourname` on Linux, `/Users/yourname` on macOS). Programs read them to customize your shell, Git, editor, etc.

**The problem:** Dotfiles are scattered in `~`. Backing them up, moving them to a new machine, or sharing them is messy if you copy files by hand.

**What Stow does:** Stow creates **symlinks** (shortcuts) in your home directory that point into a single folder (this repo). So:

- Your “real” config files live in **one place** (e.g. `~/.dotfiles`).
- In your home directory you only see **links** that point into that place.
- Edit the file in the repo → the link in `~` “sees” the same file. Backup the repo (e.g. with Git) and you’ve backed up all your dotfiles.

**GNU Stow** is the program that creates and removes those links in a consistent way. You run it from a directory that contains one folder per “package” (e.g. shell, git, vim). Stow then links the *contents* of each package into a target directory (here: your home `~`).

---

## 2. What is a symlink?

A **symlink** (symbolic link) is a special file that acts like a pointer to another file or folder. When a program opens `~/.zshrc`, the system follows the pointer and reads the file it points to (e.g. the one inside your dotfiles repo).

- **You** edit the file in the repo; the link in `~` always “shows” that same file.
- Deleting the **link** only removes the pointer, not the real file in the repo.
- Stow creates these links for you so the layout in `~` matches what programs expect (e.g. `~/.zshrc`, `~/.config/Cursor/...`).

---

## 3. Installing GNU Stow

You need Stow installed before you can run any `stow` commands.

### Linux (Debian / Ubuntu / similar)

Open a terminal and run:

```bash
sudo apt update
sudo apt install stow
```

Enter your password when asked. When it finishes, check that it worked:

```bash
stow --version
```

You should see a version number (e.g. `stow (GNU Stow) version 2.3.1`).

### macOS

If you use Homebrew:

```bash
brew install stow
```

Then:

```bash
stow --version
```

### Other systems

- **Fedora / RHEL:** `sudo dnf install stow`
- **Arch:** `sudo pacman -S stow`
- **FreeBSD:** `pkg install stow`

If your OS isn’t listed, search for “install GNU Stow” plus your distro name.

---

## 4. Where things live in this repo

This repo has a **root directory** (the folder you get when you clone it). Inside that:

- **`README.md`** — Short overview and reference (you’re reading the long guide).
- **`STOW-BEGINNER-GUIDE.md`** — This file.
- **`backups/`** — Contains two different things:
  - **`backups/stow/`** — This is the directory that holds all **Stow packages**. You will run the `stow` command from inside `backups/stow/`.
  - **`backups/periodic-backup/`** — Other backup data (e.g. crontabs). Not used by Stow for linking dotfiles.

So:

- **Stow packages** = everything that Stow will link into your home = the **direct subfolders** of **`backups/stow/`**.
- Each of those subfolders is one **package** (e.g. `shell`, `git`, `vim`). The **names** of those folders are what you pass to `stow` (e.g. `stow -vSt ~ shell`).

Folder layout (simplified):

```text
.dotfiles/                    ← repo root (e.g. ~/.dotfiles)
├── README.md
├── STOW-BEGINNER-GUIDE.md
├── backups/
│   ├── stow/                 ← run "stow" from here
│   │   ├── shell/            ← package "shell"
│   │   ├── git/              ← package "git"
│   │   ├── vim/              ← package "vim"
│   │   ├── ssh/
│   │   ├── input/
│   │   ├── cursor/
│   │   ├── terminator/
│   │   ├── bin/
│   │   ├── backups/
│   │   └── Templates/
│   └── periodic-backup/      ← not used by stow for ~
```

**Why “backups/stow”?**  
This repo was set up so that the actual Stow packages live under `backups/stow/`. The important part is: **you must run `stow` from inside `backups/stow/`** (or pass that path to Stow). The rest of the repo (README, other backups, etc.) stays out of the way of Stow.

---

## 5. How the folder structure becomes your home directory

Stow does **not** link the package folder itself. It links the **contents** of each package so that the paths inside the package mirror your home directory.

**Rule:** Everything inside a package folder is placed under the **target** (here: `~`) with the same path.

### Example 1: `shell` package

Package folder: `backups/stow/shell/`

Inside it you have files like:

- `shell/.zshrc`
- `shell/.bashrc`
- `shell/.aliases`
- `shell/.oh-my-zsh/themes/afowler.zsh-theme`

When you run `stow -vSt ~ shell` from `backups/stow/`, Stow will create in your home:

- `~/.zshrc`        → points to `…/backups/stow/shell/.zshrc`
- `~/.bashrc`       → points to `…/backups/stow/shell/.bashrc`
- `~/.aliases`      → points to `…/backups/stow/shell/.aliases`
- `~/.oh-my-zsh/themes/afowler.zsh-theme` → points to the file in `shell/.oh-my-zsh/...`

So the **structure inside** `shell/` is the same as the structure you want under `~`.

### Example 2: `cursor` package

Package folder: `backups/stow/cursor/`

It contains:

- `cursor/.config/Cursor/User/settings.json`
- `cursor/.config/Cursor/User/keybindings.json`

After stowing, you get:

- `~/.config/Cursor/User/settings.json`   → points into the repo
- `~/.config/Cursor/User/keybindings.json` → points into the repo

So **nested folders** (like `.config/Cursor/User/`) are recreated under `~` by Stow.

### Example 3: `bin` package

Package folder: `backups/stow/bin/`

It contains things like:

- `bin/change-background`
- `bin/.local/bin/env`
- `bin/.local/bin/uv`

After stowing:

- `~/change-background`           → points into repo
- `~/.local/bin/env`              → points into repo
- `~/.local/bin/uv`              → points into repo

So even paths that start with `.local` are created under your home.

### Summary table (what each package puts in `~`)

| Package      | What appears in your home directory |
| ------------ | ------------------------------------ |
| **shell**    | `.zshrc`, `.bashrc`, `.profile`, `.aliases`, `.functions`, `.oh-my-zsh/...`, etc. |
| **git**      | `.gitconfig`, `.gitignore` |
| **vim**      | `.vimrc` |
| **ssh**      | `.ssh/config` |
| **input**    | `.inputrc` (readline config) |
| **cursor**   | `.config/Cursor/User/settings.json`, `keybindings.json` |
| **terminator** | `.config/terminator/config` |
| **bin**      | `change-background`, `.local/bin/env`, `.local/bin/uv`, etc. |
| **backups**  | Files under `backups/` and `.backups/` (lists and dconf backups) |
| **Templates**| `Templates/main.r`, `Templates/main.cpp` |

Understanding this “package contents mirror `~`” idea is the key to understanding Stow.

---

## 6. Step-by-step: linking your dotfiles (stowing)

Follow these steps in order. Use your own repo URL if you’ve forked this.

### Step 1: Open a terminal

Open your usual terminal (e.g. GNOME Terminal, Konsole, iTerm, Terminal.app).

### Step 2: Install Stow (if you haven’t already)

See [Installing GNU Stow](#3-installing-gnu-stow) above.

### Step 3: Go to your home directory

```bash
cd ~
```

(`~` is shorthand for your home directory.)

### Step 4: (Optional) Remove an old dotfiles clone

If you already have a `.dotfiles` folder and want to start fresh:

```bash
rm -rf .dotfiles
```

**Warning:** This deletes that folder and everything in it. Only do this if you don’t need anything in it (or you’ve backed it up).

### Step 5: Clone this repository

```bash
git clone https://github.com/YOUR_GITHUB_USERNAME/.dotfiles.git
```

You should now have `~/.dotfiles/` with files like `README.md` and `backups/stow/` inside it.

### Step 6: Go into the Stow directory

All Stow commands must be run from the directory that **contains** the package folders. In this repo, that’s `backups/stow`:

```bash
cd ~/.dotfiles/backups/stow
```

Check that you see the package folders:

```bash
ls
```

You should see names like `bin`, `cursor`, `git`, `shell`, `vim`, etc.

### Step 7: Preview what Stow will do (dry run)

Before creating any links, do a **dry run**. The `-n` flag means “don’t change anything, only show what would happen”:

```bash
stow -nvSt ~ *
```

- **`-n`** = no changes (preview)
- **`-v`** = verbose (explain each action)
- **`-S`** = stow (create links)
- **`-t ~`** = target directory is your home
- **`*`** = every folder in the current directory (every package)

Read the output. It will list symlinks that would be created (e.g. “LINK: .zshrc => …”).

### Step 8: Resolve conflicts (if Stow reports any)

If Stow says something like “existing file is in the way” or “cannot stow”, it means you already have a file or directory at that path (e.g. a real `~/.zshrc`). Stow won’t overwrite it.

Options:

- **Replace your current file with the repo’s version:**  
  Back up your current file if you care about it, then remove it and run Stow again.  
  Example for `.zshrc`:  
  `mv ~/.zshrc ~/.zshrc.bak`  
  Then run the stow command again.
- **Skip that package:**  
  Don’t use `*`; stow only the packages you want (see [Linking only some packages](#8-linking-only-some-packages)).
- **Keep your file and don’t stow that package** for now.

### Step 9: Actually create the links

When the preview looks correct and you’ve dealt with any conflicts, run the same command **without** `-n`:

```bash
stow -vSt ~ *
```

Links will be created. You can check, for example:

```bash
ls -la ~/.zshrc
```

You should see that `~/.zshrc` is a symlink pointing into `~/.dotfiles/backups/stow/shell/.zshrc` (or similar path).

### Step 10: (Optional) Restore a shell config

If you removed `~/.bashrc` (or didn’t have one) and you want to use the repo’s shell config, open a **new** terminal tab or window so your shell reloads config. If you use Zsh, ensure Zsh and Oh My Zsh are installed (see README).

You’re done. Your dotfiles are now “active” via symlinks.

---

## 7. Unlinking (unstowing)

To **remove** the symlinks Stow created (without deleting the real files in the repo), you **unstow** with the **`-D`** flag.

### Unstow all packages

From the same directory as before:

```bash
cd ~/.dotfiles/backups/stow
stow -nvDt ~ *    # preview what would be unlinked
stow -vDt ~ *     # actually remove the links
```

### Unstow one or more packages

```bash
stow -vDt ~ shell git
```

This only removes the links that the `shell` and `git` packages created. The files in the repo stay where they are.

---

## 8. Linking only some packages

You don’t have to use `*`. You can stow or unstow by package name.

**Link only `shell` and `git`:**

```bash
cd ~/.dotfiles/backups/stow
stow -vSt ~ shell git
```

**Link only `vim`:**

```bash
stow -vSt ~ vim
```

**Unlink only `cursor`:**

```bash
stow -vDt ~ cursor
```

Package names are exactly the folder names under `backups/stow/`: `shell`, `git`, `vim`, `ssh`, `input`, `cursor`, `terminator`, `bin`, `backups`, `Templates`.

---

## 9. Common issues and fixes

### “stow: command not found”

Stow isn’t installed or isn’t on your PATH. Install it (see [Installing GNU Stow](#3-installing-gnu-stow)) and try again.

### “stow: ... existing file is in the way”

You already have a file or directory at that path (e.g. a real `~/.zshrc`). Stow won’t overwrite it.

- Back up the existing file: `mv ~/.zshrc ~/.zshrc.bak`
- Run stow again.  
Or stow only packages that don’t conflict (don’t use `*`).

### “Cannot stow package X”

Often the same as above: something already exists where Stow wants to put a link. Remove or move that file/directory, or skip that package.

### I ran stow from the wrong directory

Stow must be run from the directory that **contains** the package folders. In this repo that’s:

```bash
cd ~/.dotfiles/backups/stow
```

Then run `stow -vSt ~ ...`. If you run `stow` from `~/.dotfiles` (the repo root), it will look for packages there and won’t find the right structure.

### After stowing, a program still uses old config

- Some programs only read config when they start. Close and reopen the program (or open a new terminal).
- Check that the symlink is there: `ls -la ~/.zshrc` (or whatever file). It should point into `.dotfiles/backups/stow/...`.

### I want to edit my config

Edit the file **inside the repo** (e.g. `~/.dotfiles/backups/stow/shell/.zshrc`). Because `~/.zshrc` is a symlink to that file, the program will see your changes. You can also edit via the link (e.g. `nano ~/.zshrc`); you’re still editing the same file in the repo.

---

## 10. Browser profiles (Firefox / Chrome) for workflow functions

The **shell** package includes workflow functions (e.g. `study`, `university`, `work`, `personal`) that open your editor plus a **browser with a specific profile**. That keeps bookmarks, logins, and history separate per context (study, work, etc.). To use them, create the profiles once in Firefox or Chrome, then refer to them by name in the functions.

### Firefox: creating and using profiles

1. **Open the profile manager** (with Firefox closed, or from a terminal):
   ```bash
   firefox -P
   ```
   Or in a running Firefox: open `about:profiles` in the address bar.

2. **Create a new profile**  
   Click “Create a new profile”, give it a name (e.g. **University**, **Work**, **Default**). Choose a folder or use the default. Finish the wizard.

3. **Use the profile from the command line**  
   Launch Firefox with that profile by name:
   ```bash
   firefox -P University
   ```
   So in `~/.functions`, a line like:
   ```bash
   nohup firefox -P University &
   ```
   starts Firefox with the profile named **University**. Create profiles whose names match what your workflow functions use (e.g. `University`, `Work`, `default`).

4. **Optional: open specific URLs in that profile**  
   You can pass URLs after the profile:
   ```bash
   firefox -P Work 'https://mail.example.com' 'https://docs.example.com' &
   ```
   The workflow functions in this repo use this pattern; edit the URLs in `~/.functions` to match your needs.

### Google Chrome / Chromium: profiles

Chrome uses “profiles” that show up as **Profile 1**, **Profile 2**, or a custom name. The command line refers to them by **directory name**, not the display name.

1. **Create or switch profiles in Chrome**  
   Click the profile icon (top right) → “Add” or “Manage profiles”. Create profiles (e.g. “Study”, “Work”) and give them short names.

2. **Find the profile directory name**  
   Chrome stores profiles under `~/.config/google-chrome/` (Linux) or `~/Library/Application Support/Google/Chrome/` (macOS). Profile folders are named like `Default`, `Profile 1`, `Profile 2`, or `System Profile`. In Chrome, go to `chrome://version` and check “Profile Path” to see the folder name (e.g. `Profile 4`).

3. **Launch Chrome with that profile from the shell**  
   ```bash
   google-chrome --profile-directory="Profile 4"
   ```
   Or with URLs:
   ```bash
   google-chrome --profile-directory="Profile 4" "https://example.com"
   ```
   In `~/.functions`, the **study** workflow can use `--profile-directory="Default"` or your chosen profile name; replace it with the profile directory you want (e.g. `Profile 4` for a “Study” profile).

4. **Chromium**  
   Same idea; the binary is often `chromium-browser` or `chromium`, and the config path is usually `~/.config/chromium/`.

### Summary

| Browser   | Create profile              | Use in workflow (example)                    |
|----------|-----------------------------|-----------------------------------------------|
| Firefox  | `firefox -P` → create “Work” | `firefox -P Work` or `firefox -P University`  |
| Chrome   | Profile icon → Add profile  | `google-chrome --profile-directory="Profile 4"`|

After creating the profiles, the workflow functions in `~/.functions` (e.g. `university`, `work`, `study`) will open the correct browser profile when you run them. Edit those functions to use your actual profile names or directory names.

---

## 11. Quick reference

| Task | Command |
|------|--------|
| Go to stow directory | `cd ~/.dotfiles/backups/stow` |
| Preview link all | `stow -nvSt ~ *` |
| Link all packages | `stow -vSt ~ *` |
| Link specific packages | `stow -vSt ~ shell git vim` |
| Preview unlink all | `stow -nvDt ~ *` |
| Unlink all | `stow -vDt ~ *` |
| Unlink specific | `stow -vDt ~ cursor` |

**Flags:**

- **`-n`** — No changes (dry run). Use for preview.
- **`-v`** — Verbose output.
- **`-S`** — Stow (create links).
- **`-D`** — Unstow (remove links).
- **`-t ~`** — Target directory (your home).

**Where packages are:** `~/.dotfiles/backups/stow/`  
**What to run:** All `stow` commands from inside `~/.dotfiles/backups/stow/`.

---

For a shorter overview and backup/restore commands, see [README.md](README.md).
