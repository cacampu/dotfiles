#!/bin/bash
# 非公開の環境リポジトリ（自作アプリと個人的な設定）があれば、取得してその sync を実行する。
# 公開の dotfiles には中身を置かない。
#
#   DOTFILES_PRIVATE_REPO=<git URL> ~/.dotfiles/private-env.sh   # 初回（クローンして実行）
#   ~/.dotfiles/private-env.sh                                   # 2回目以降
#
# 置き場所は DOTFILES_PRIVATE_DIR（既定 ~/dev/ops/env）。そのリポジトリの ./sync を実行する。
set -euo pipefail

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'
log()  { printf "${GREEN}[dotfiles]${NC} %s\n" "$1"; }
warn() { printf "${YELLOW}[dotfiles]${NC} %s\n" "$1"; }

dir="${DOTFILES_PRIVATE_DIR:-$HOME/dev/ops/env}"
repo="${DOTFILES_PRIVATE_REPO:-}"

if [ ! -d "$dir" ]; then
    if [ -z "$repo" ]; then
        log "非公開の環境は未設定です（使う場合は、SSH 鍵が使える新しいシェルで:"
        log "  DOTFILES_PRIVATE_REPO=<git URL> ~/.dotfiles/private-env.sh ）"
        exit 0
    fi
    if ! git ls-remote "$repo" >/dev/null 2>&1; then
        warn "$repo を読めません。新しいシェルで ssh-add -l が鍵を出すか確かめてから、もう一度実行してください。"
        exit 0
    fi
    mkdir -p "$(dirname "$dir")"
    git clone "$repo" "$dir"
fi

if [ ! -x "$dir/sync" ]; then
    warn "$dir/sync がありません"
    exit 1
fi
exec "$dir/sync" "$@"
