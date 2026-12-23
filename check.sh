#!/bin/sh
# Checks that this server has the packages and settings of this repository. It changes nothing.
cd "$(dirname "$0")" || exit 1

# Prints "yes" if the command before it worked, "NO" if it did not.
answer() { if [ $? = 0 ]; then echo "yes  $1"; else echo "NO   $1"; fi; }
same() { cmp -s "$1" "$2"; answer "$2"; }

echo "== Are the packages installed?"
for name in $(cat packages.txt); do
  dpkg -s "$name" 2>/dev/null | grep -q '^Status: .* installed$'; answer "$name"
done

echo "== Are the settings in place?"
same .bashrc ~/.bashrc
same .vimrc ~/.vimrc
same .gitconfig ~/.gitconfig
same .config/tmux/tmux.conf ~/.config/tmux/tmux.conf
same .config/btop/btop.conf ~/.config/btop/btop.conf
same .config/fetch/config ~/.config/fetch/config
same 01-custom-welcome /etc/update-motd.d/01-custom-welcome
same console-setup /etc/default/console-setup
same lid.conf /etc/systemd/logind.conf.d/lid.conf
test ! -x /etc/update-motd.d/10-uname; answer "/etc/update-motd.d/10-uname (off)"
grep -q 'rotate 120$' /etc/logrotate.d/apt; answer "/etc/logrotate.d/apt (120 months)"
