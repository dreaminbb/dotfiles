#!/usr/bin/env bash
set -euo pipefail

SOURCE="${BASH_SOURCE[0]}"
while [[ -L "$SOURCE" ]]; do
	SOURCE_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"
	SOURCE="$(readlink "$SOURCE")"
	[[ "$SOURCE" != /* ]] && SOURCE="${SOURCE_DIR}/${SOURCE}"
done
DOTFILES_DIR="$(cd -P "$(dirname "$SOURCE")" && pwd)"

# [リンク元 相対パス]:[リンク先 絶対パス]
TARGETS=(
	".zshrc:${HOME}/.zshrc"
	".config/nvim:${HOME}/.config/nvim"
	".config/ghostty:${HOME}/.config/ghostty"
	".tmux.conf:${HOME}/.tmux.conf"
	".config/aerospace:${HOME}/.config/aerospace"
	".config/borders:${HOME}/.config/borders"
	".config/herdr:${HOME}/.config/herdr"
)

echo "Setting up symlinks..."

for target in "${TARGETS[@]}"; do
	src_rel="${target%%:*}"
	dest="${target#*:}"
	src="${DOTFILES_DIR}/${src_rel}"

	# リンク元の存在確認
	if [[ ! -e "$src" ]]; then
		echo "Warning: Source not found: $src (Skipped)" >&2
		continue
	fi

	# リンク先の親ディレクトリ作成
	dest_dir="$(dirname "$dest")"
	if [[ ! -d "$dest_dir" ]]; then
		mkdir -p "$dest_dir"
	fi

	# 既存のシンボリックリンク以外のファイル/ディレクトリを退避
	if [[ -e "$dest" && ! -L "$dest" ]]; then
		backup="${dest}.backup.$(date +%Y%m%d%H%M%S)"
		echo "Backing up existing file: $dest -> $backup"
		mv "$dest" "$backup"
	fi

	# シンボリックリンク作成 (-s: symbolic, -n: treat symlink to dir as file, -f: overwrite)
	ln -snf "$src" "$dest"
	echo "Linked: $src -> $dest"
done

echo "Completed successfully."
