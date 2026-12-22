# 홈서버 설정

데비안 13을 깐 노트북 서버에서 직접 바꾼 설정. 서버를 새로 깔았을 때 되돌리는 용도입니다.

## 파일 위치

| 파일 | 넣을 곳 | 내용 |
|---|---|---|
| `.bashrc` | `~/` | PATH에 `~/.local/bin` 추가 |
| `.vimrc` | `~/` | vi에서 방향키와 백스페이스가 되게 |
| `.config/tmux/tmux.conf` | `~/.config/tmux/` | tmux 단축키(Ctrl+a)와 상태줄 |
| `.config/btop/btop.conf` | `~/.config/btop/` | btop 화면 |
| `.config/fetch/config` | `~/.config/fetch/` | fetch에 보여 줄 항목 |
| `01-custom-welcome` | `/etc/update-motd.d/` | 로그인 인사말 (실행 권한 필요) |
| `console-setup` | `/etc/default/` | 노트북 화면 글꼴 크기 |
| `lid.conf` | `/etc/systemd/logind.conf.d/` | 덮개를 닫아도 안 꺼지게 |
| `packages.txt` | 그대로 둠 | 직접 깐 apt 패키지 목록 |
| `my-packages.sh` | 그대로 둠 | `packages.txt`를 다시 만드는 스크립트 |

## 새 서버에 적용

'''sh
sudo apt update
sudo apt install -y git
git clone https://github.com/hyunseop827/server-dotfiles.git ~/backups
cd ~/backups
sudo apt install -y $(cat packages.txt)

# 홈 폴더
cp -r .bashrc .vimrc .config ~/

# /etc
sudo mkdir -p /etc/systemd/logind.conf.d
sudo cp 01-custom-welcome /etc/update-motd.d/
sudo cp console-setup /etc/default/
sudo cp lid.conf /etc/systemd/logind.conf.d/

# 로그인할 때 나오는 커널 정보 끄기
sudo chmod -x /etc/update-motd.d/10-uname
# apt 기록을 12개월에서 120개월로
sudo sed -i 's/rotate 12$/rotate 120/' /etc/logrotate.d/apt
```

재부팅하면 모두 적용됩니다.

## 따로 할 것

- Claude Code: `curl -fsSL https://claude.ai/install.sh | bash`
- [fetch](https://github.com/areofyl/fetch): 받아서 `make`, `sudo make install`
- Ghostty로 접속할 때는 맥에서 `infocmp -x xterm-ghostty | ssh 사용자@서버주소 -- tic -x -`
- 새 서버에서도 푸시하려면 SSH 키를 깃허브에 등록하고 `git remote set-url origin git@github.com:hyunseop827/server-dotfiles.git`
