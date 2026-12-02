#!/bin/bash
set -e

# dotfilesディレクトリの場所
DOTFILES_DIR="$HOME/dotfiles"

# リンクを貼りたいファイル・フォルダのリスト（$HOMEからの相対パスで書く）
TARGETS=(
    ".vimrc"
    ".gitconfig"
    ".config/xfce4"
    ".config/Thunar"
    ".config/fcitx5"
    ".config/fontconfig"
)

for target in "${TARGETS[@]}"; do
    src="$DOTFILES_DIR/$target"
    dest="$HOME/$target"

    # リンク先の親フォルダがなければ作る
    mkdir -p "$(dirname "$dest")"

    # 既存のファイル・フォルダがあれば削除
    rm -rf "$dest"

    # シンボリックリンクを作成
    ln -s "$src" "$dest"
    echo "Linked: $target"
done

echo "Done!"
