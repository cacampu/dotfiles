# セットアップ手順

- **WSL / Linux 側**: `install.sh` が `.config/` 以下を `$HOME/.config/` へ symlink(編集した瞬間に反映される)
- **Windows 側**: [chezmoi](https://www.chezmoi.io/) をネイティブに実行し、`AppData/` 以下をエディタ設定として配備

## 新しい Windows PC(推奨: ワンライナー)

管理者 PowerShell で:

```powershell
irm https://raw.githubusercontent.com/cacampu/dotfiles/main/bootstrap.ps1 | iex
```

これだけで以下がすべて実行される:

1. WSL の確認(未インストールなら `wsl --install` → **再起動 → Ubuntu を一度起動して
   ユーザーを作成 → もう一度同じコマンドを実行**)
2. npiperelay のインストールと `~/.ssh` の準備(SSH agent relay 用)
3. VSCode / Zed 本体のインストール(winget)
4. chezmoi のインストールと Windows エディタ設定(VSCode / Zed)の配備
5. VSCode 拡張機能のインストール
6. winget で PowerShell 7・starship・JetBrainsMono Nerd Font・herdr-core を導入
   (herdr-app は winget にないので、未導入なら https://herdr.dev/ の案内を表示)
7. pwsh 7 の `$PROFILE` に `windows/profile.ps1`(starship の init)を読む1行を追加。
   場所は MyDocuments から求めるので、管理者の Windows PowerShell 5.1 から実行しても
   pwsh 7 のプロファイルになる(以前の版が足した starship の行はこのとき外す)
8. WSL 内でのクローン(HTTPS・認証不要)と `install-wsl.sh` の実行
   (`/etc/wsl.conf` 更新にともなう WSL 再起動も自動で処理)
9. herdr に WSL をマシン `wsl` として登録(`wsl.exe` 経由。WSL 側の sshd は不要)

SSH 鍵や PAT の事前準備は不要。push できるようにするには、セットアップ完了後に
WSL 内で `gh auth login` を実行する(`gh` はセットアップで導入済み)。

## Linux(デスクトップ)

```bash
git clone https://github.com/cacampu/dotfiles.git ~/.dotfiles
cd ~/.dotfiles
./install-linux.sh
```

## 手動で WSL のみセットアップする場合

```bash
git clone https://github.com/cacampu/dotfiles.git ~/.dotfiles
~/.dotfiles/install-wsl.sh
```

npiperelay が必要なので、Windows 側で先に `bootstrap.ps1` を実行しておくこと。
SSH agent relay の仕組みは [ssh-relay.md](ssh-relay.md) を参照。

## 非公開の環境(任意)

自作アプリや公開しない設定は、別の非公開リポジトリに置く。そのリポジトリは
`sync` を持ち、アプリごとのインストールと更新をまとめて行う。公開の dotfiles には
中身を置かず、入口の `private-env.sh` だけを持つ。

```bash
# 初回: SSH 鍵が使える新しいシェルで
DOTFILES_PRIVATE_REPO=<git URL> ~/.dotfiles/private-env.sh
# 2回目以降(install-wsl.sh / install-linux.sh の最後でも自動で呼ばれる)
~/.dotfiles/private-env.sh
```

置き場所は `DOTFILES_PRIVATE_DIR`(既定 `~/dev/ops/env`)。
