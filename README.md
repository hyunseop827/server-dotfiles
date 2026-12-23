# server-dotfiles

Settings of my home server. Written for **Debian 13 (trixie)**.

- `home/`: copy to `~/`
- `etc/`: copy to `/etc/`
- `packages.txt`: what I installed with apt (`my-packages.sh` updates this list)
- Not from apt: Claude Code and [fetch](https://github.com/areofyl/fetch)

## On a new server

```sh
sudo apt update
sudo apt install -y git
git clone https://github.com/hyunseop827/server-dotfiles.git ~/backups
cd ~/backups
sudo apt install -y $(cat packages.txt)
cp -r home/. ~/
sudo cp -r etc/. /etc/

# These two settings have no file
sudo chmod -x /etc/update-motd.d/10-uname                    # hide the kernel information at login
sudo sed -i 's/rotate 12$/rotate 120/' /etc/logrotate.d/apt  # keep the apt logs for 120 months
```

Then reboot.
