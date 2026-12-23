#!/bin/sh
# Compares this server with the repository. It changes nothing.
cd "$(dirname "$0")" || exit 1

echo "== Different on the server (nothing listed: all the same)"
same() { cmp -s "$1" "$2" || echo "$2"; }
same .bashrc ~/.bashrc
same .vimrc ~/.vimrc
same .gitconfig ~/.gitconfig
same .config/tmux/tmux.conf ~/.config/tmux/tmux.conf
same .config/btop/btop.conf ~/.config/btop/btop.conf
same .config/fetch/config ~/.config/fetch/config
same 01-custom-welcome /etc/update-motd.d/01-custom-welcome
same console-setup /etc/default/console-setup
same lid.conf /etc/systemd/logind.conf.d/lid.conf
[ -x /etc/update-motd.d/10-uname ] && echo "/etc/update-motd.d/10-uname (still on)"
grep -q 'rotate 12$' /etc/logrotate.d/apt && echo "/etc/logrotate.d/apt (still 12 months)"

echo "== Changed in /etc since Debian was installed, but not kept here"
sudo find /etc -type f -newer /var/log/installer |
  grep -vE '/(01-custom-welcome|default/console-setup|lid\.conf|logrotate\.d/apt)$' |
  grep -vE '^/etc/(shells|resolv\.conf|ld\.so\.cache|console-setup/.*)$' # written by the system
