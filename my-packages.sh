#!/bin/sh
# 내가 apt install로 깐 패키지 이름을 ~/packages.txt에 모아 둔다.
list=~/backups/packages.txt
touch "$list"
{
  cat "$list"
  zcat -f /var/log/apt/history.log* |
    grep -E '^Commandline: apt(-get)? (.* )?install ' | grep -v APT::Status-Fd |
    sed -E 's/^.* install //' |
    tr ' ' '\n'
} |
  grep -E '^[a-z0-9][a-z0-9+.-]+$' |
  sort -u |
  while read -r p; do
    dpkg-query -W -f='${db:Status-Abbrev} ${Package}\n' "$p" 2>/dev/null
  done |
  awk '$1 == "ii" { print $2 }' > "$list.new"
mv "$list.new" "$list"
cat "$list"
