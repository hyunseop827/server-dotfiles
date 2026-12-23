# server-dotfiles

Settings of my home server, kept so that I can set up a new one the same way.

Written for **Debian 13 (trixie)**. On other distributions, paths and package names may be different.

## Contents

- **Home folder**: `.bashrc`, `.vimrc`, `.gitconfig`, and `.config/` for tmux, btop and fetch
- **System**: `01-custom-welcome` (login message), `console-setup` (font size of the laptop screen), `lid.conf` (keep running with the lid closed)
- **Packages**: `packages.txt` (what I installed with apt), `my-packages.sh` (updates that list)
- **Check**: `check.sh` (shows what is different between the server and this repository)

## Where the files go

| File | Location |
|---|---|
| `.bashrc` | `~/` |
| `.vimrc` | `~/` |
| `.gitconfig` | `~/` |
| `.config/tmux/tmux.conf` | `~/.config/tmux/` |
| `.config/btop/btop.conf` | `~/.config/btop/` |
| `.config/fetch/config` | `~/.config/fetch/` |
| `01-custom-welcome` | `/etc/update-motd.d/` |
| `console-setup` | `/etc/default/` |
| `lid.conf` | `/etc/systemd/logind.conf.d/` |

## Set up everything at once

```sh
# Install git, get this repository, install the packages
sudo apt update
sudo apt install -y git
git clone https://github.com/hyunseop827/server-dotfiles.git ~/backups
cd ~/backups
sudo apt install -y $(cat packages.txt)

# Files in the home folder
cp -r .bashrc .vimrc .gitconfig .config ~/

# Files in /etc
sudo mkdir -p /etc/systemd/logind.conf.d
sudo cp 01-custom-welcome /etc/update-motd.d/
sudo cp console-setup /etc/default/
sudo cp lid.conf /etc/systemd/logind.conf.d/

# Hide the kernel information that Debian shows at login
sudo chmod -x /etc/update-motd.d/10-uname

# Keep the apt logs for 120 months instead of 12
sudo sed -i 's/rotate 12$/rotate 120/' /etc/logrotate.d/apt
```

Reboot to apply everything. Then `sh check.sh` shows if something is missing.

## Done separately

- Claude Code: `curl -fsSL https://claude.ai/install.sh | bash`
- [fetch](https://github.com/areofyl/fetch): clone it, then `make` and `sudo make install`
- Logging in without a password, on the Mac: `ssh-copy-id user@server`
- Ghostty, on the Mac: `infocmp -x xterm-ghostty | ssh user@server -- tic -x -`
- Pushing from a new server: add its SSH key to GitHub, then `git remote set-url origin git@github.com:hyunseop827/server-dotfiles.git`
- [server-dashboard](https://github.com/hyunseop827/server-dashboard) and [home-tunnel](https://github.com/hyunseop827/home-tunnel) keep their own settings
