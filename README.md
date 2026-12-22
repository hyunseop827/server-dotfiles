# 홈서버 설정

데비안 13을 깐 노트북 서버에서 직접 바꾼 설정. 서버를 새로 깔았을 때 되돌리는 용도입니다.

## 파일 위치

| 파일 | 파일 입력 위치 |
|---|---|
| `.bashrc` | `~/` |
| `.vimrc` | `~/` | 
| `.config/tmux/tmux.conf` | `~/.config/tmux/` |
| `.config/btop/btop.conf` | `~/.config/btop/` |
| `.config/fetch/config` | `~/.config/fetch/` |
| `01-custom-welcome` | `/etc/update-motd.d/` |
| `console-setup` | `/etc/default/` |
| `lid.conf` | `/etc/systemd/logind.conf.d/` |
| `packages.txt` | -  |
| `my-packages.sh` | - |

## 새 서버에 적용

```sh
# git 설치 및 apt 저장소 접근
sudo apt update
sudo apt install -y git
git clone https://github.com/hyunseop827/server-dotfiles.git ~/backups
cd ~/backups
sudo apt install -y $(cat packages.txt)

# ~에 위치할 파일 복사
cp -r .bashrc .vimrc .config ~/

# /etc
sudo mkdir -p /etc/systemd/logind.conf.d
sudo cp 01-custom-welcome /etc/update-motd.d/
sudo cp console-setup /etc/default/
sudo cp lid.conf /etc/systemd/logind.conf.d/

# 로그인할 때 나오는 커널 정보 끄기 (데비안 기본 위치)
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
- 대시보드: [server-dashboard](https://github.com/hyunseop827/server-dashboard)의 README대로 빌드하고 systemd에 등록
