#!/usr/bin/env bash
# Forcefully links dotfiles into the system.
#
# author: andreasl

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dotfiles_dir="${script_dir}"

ln -sf "$dotfiles_dir/.vim" "$HOME"
ln -sf "$dotfiles_dir/.vimrc" "$HOME/.vimrc"

ln -sf "$dotfiles_dir/.gitconfig" "$HOME/.gitconfig"
ln -sf "$dotfiles_dir/.gitignore_global" "$HOME/.gitignore_global"
ln -sf "$dotfiles_dir/.gvimrc" "$HOME/.gvimrc"
ln -sf "$dotfiles_dir/.multitailrc" "$HOME/.multitailrc"
ln -sf "$dotfiles_dir/.sqliterc" "$HOME/.sqliterc"
ln -sf "$dotfiles_dir/.tigrc" "$HOME/.tigrc"
ln -sf "$dotfiles_dir/.tmux.conf" "$HOME/.tmux.conf"

mkdir -p "$HOME/.config"
ln -sf "$dotfiles_dir/.config/mimeapps.list" "$HOME/.config/mimeapps.list"
ln -sf "$dotfiles_dir/.config/user-dirs.dirs" "$HOME/.config/user-dirs.dirs"
ln -sf "$dotfiles_dir/.config/user-dirs.locale" "$HOME/.config/user-dirs.locale"

mkdir -p "$HOME/.config/alacritty"
ln -sf "$dotfiles_dir/.config/alacritty/alacritty-colors.toml" "$HOME/.config/alacritty/alacritty-colors.toml"
ln -sf "$dotfiles_dir/.config/alacritty/alacritty-linux.toml" "$HOME/.config/alacritty/alacritty.toml"

mkdir -p "$HOME/.config/autostart"
ln -sf "$dotfiles_dir/.config/autostart/urserver.desktop" "$HOME/.config/autostart/urserver.desktop"

mkdir -p "$HOME/.config/bpython"
ln -sf "$dotfiles_dir/.config/bpython/config" "$HOME/.config/bpython/config"
ln -sf "$dotfiles_dir/.config/bpython/my.theme" "$HOME/.config/bpython/my.theme"

mkdir -p "$HOME/.config/Code/User"
ln -sf "$dotfiles_dir/.config/Code/User/keybindings.json" "$HOME/.config/Code/User/keybindings.json"
ln -sf "$dotfiles_dir/.config/Code/User/settings.json" "$HOME/.config/Code/User/settings.json"
mkdir -p "$HOME/.config/Code/User/snippets"
ln -sf "$dotfiles_dir/.config/Code/User/snippets/barns-snippets.code-snippets" "$HOME/.config/Code/User/snippets/barns-snippets.code-snippets"

mkdir -p "$HOME/.config/feh"
ln -sf "$dotfiles_dir/.config/feh/keys" "$HOME/.config/feh/keys"

mkdir -p "$HOME/.config/fish"
ln -sf "$dotfiles_dir/.config/fish/config.fish" "$HOME/.config/fish/config.fish"
ln -sf "$dotfiles_dir/.config/fish/abbreviations.fish" "$HOME/.config/fish/abbreviations.fish"
ln -sf "$dotfiles_dir/.config/fish/aliases.fish" "$HOME/.config/fish/aliases.fish"
ln -sf "$dotfiles_dir/.config/fish/environment-variables.fish" "$HOME/.config/fish/environment-variables.fish"
ln -sf "$dotfiles_dir/.config/fish/functions.fish" "$HOME/.config/fish/functions.fish"
ln -sf "$dotfiles_dir/.config/fish/key-bindings.fish" "$HOME/.config/fish/key-bindings.fish"
ln -sf "$dotfiles_dir/.config/fish/vimlike-bookmarks.fish" "$HOME/.config/fish/vimlike-bookmarks.fish"

mkdir -p "$HOME/.config/fish/completions"
ln -sf "$dotfiles_dir/.config/fish/completions/aws.fish" "$HOME/.config/fish/completions/aws.fish"

mkdir -p "$HOME/.config/ghostty"
ln -sf "$dotfiles_dir/.config/ghostty/config.ghostty" "$HOME/.config/ghostty/config.ghostty"

mkdir -p "$HOME/.config/lf"
ln -sf "$dotfiles_dir/.config/lf/lfrc" "$HOME/.config/lf/lfrc"
ln -sf "$dotfiles_dir/.config/lf/bulkrename.sh" "$HOME/.config/lf/bulkrename.sh"
ln -sf "$dotfiles_dir/.config/lf/previewer.sh" "$HOME/.config/lf/previewer.sh"

mkdir -p "$HOME/.config/opencode"
ln -sf "$dotfiles_dir/.config/opencode/AGENTS.md" "$HOME/.config/opencode/AGENTS.md"
ln -sf "$dotfiles_dir/.config/opencode/opencode.json" "$HOME/.config/opencode/opencode.json"
ln -sf "$dotfiles_dir/.config/opencode/tui.json" "$HOME/.config/opencode/tui.json"
mkdir -p "$HOME/.config/opencode/themes"
ln -sf "$dotfiles_dir/.config/opencode/themes/vercel.json" "$HOME/.config/opencode/themes/vercel.json"

mkdir -p "$HOME/.claude"
ln -sf "$dotfiles_dir/.config/opencode/AGENTS.md" "$HOME/.claude/CLAUDE.md"
ln -sf "$dotfiles_dir/.claude/settings.json" "$HOME/.claude/settings.json"
ln -sf "$dotfiles_dir/.claude/statusline.sh" "$HOME/.claude/statusline.sh"
mkdir -p "$HOME/.claude/skills"
rm "$HOME/.claude/skills/tts"
ln -sf "$dotfiles_dir/.claude/skills/tts" "$HOME/.claude/skills/tts"
rm "$HOME/.claude/skills/email-inbox"
ln -sf "$dotfiles_dir/.claude/skills/email-inbox" "$HOME/.claude/skills/email-inbox"
rm "$HOME/.claude/skills/todo"
ln -sf "$dotfiles_dir/.claude/skills/todo" "$HOME/.claude/skills/todo"
rm "$HOME/.claude/skills/plannit"
ln -sf "$dotfiles_dir/.claude/skills/plannit" "$HOME/.claude/skills/plannit"
rm "$HOME/.claude/skills/pr-review"
ln -sf "$dotfiles_dir/.claude/skills/pr-review" "$HOME/.claude/skills/pr-review"

mkdir -p "$HOME/.config/run-or-raise"
ln -sf "$dotfiles_dir/.config/run-or-raise/shortcuts.conf" "$HOME/.config/run-or-raise/shortcuts.conf"

mkdir -p "$HOME/.config/qttsserv"
ln -sf "$dotfiles_dir/.config/qttsserv/config.toml" "$HOME/.config/qttsserv/config.toml"

mkdir -p "$HOME/.config/sccache"
ln -sf "$dotfiles_dir/.config/sccache/config" "$HOME/.config/sccache/config"

mkdir -p "$HOME/.config/sublime-text"
ln -sf "$dotfiles_dir/.config/sublime-text/Packages" "$HOME/.config/sublime-text/"
mkdir -p "$HOME/.config/sublime-text/Installed Packages"
ln -sf "$dotfiles_dir/.config/sublime-text/Installed Packages/Theme - Asphalt.sublime-package" \
    "$HOME/.config/sublime-text/Installed Packages/Theme - Asphalt.sublime-package"

mkdir -p "$HOME/.config/xpad"
ln -sf "$dotfiles_dir/.config/xpad/default-style" "$HOME/.config/xpad/default-style"
mkdir -p "$HOME/.config/xpad/trigger"
ln -sf "$dotfiles_dir/.config/xpad/trigger/GEORGIAN-trigger.sh" "$HOME/.config/xpad/trigger/GEORGIAN-trigger.sh"

mkdir -p "$HOME/.pi/agent"
ln -sf "$dotfiles_dir/.pi/agent/modes.config.json" "$HOME/.pi/agent/modes.config.json"
ln -sf "$dotfiles_dir/.pi/agent/models.json" "$HOME/.pi/agent/models.json"
ln -sf "$dotfiles_dir/.pi/agent/pi-ollama.json" "$HOME/.pi/agent/pi-ollama.json"
ln -sf "$dotfiles_dir/.pi/agent/settings.json" "$HOME/.pi/agent/settings.json"

mkdir -p "$HOME/.urserver/remotes"
ln -sf "$dotfiles_dir/.urserver/remotes/custom" "$HOME/.urserver/remotes/"

case "$(uname -n)" in
barn-ultra | andreasl-yoga)

    ln -sf "$dotfiles_dir/.config/edm/edmrc-barn" "$HOME/.config/edm/edmrc"
    rm "$HOME/.config/reposets"
    ln -sf "$dotfiles_dir/.config/reposets-barn" "$HOME/.config/reposets"
    mkdir -p "$HOME/.config/Nextcloud"
    ln -sf "$dotfiles_dir/.config/Nextcloud/sync-exclude.lst" "$HOME/.config/Nextcloud/sync-exclude.lst"
    ;;
bee)

    rm "$HOME/.config/reposets"
    ln -sf "$dotfiles_dir/.config/reposets-bee" "$HOME/.config/reposets"
    ;;
*work*)

    ln -sf "$dotfiles_dir/.config/edm/edmrc-work" "$HOME/.config/edm/edmrc"
    rm "$HOME/.config/reposets"
    ln -sf "$dotfiles_dir/.config/reposets-work" "$HOME/.config/reposets"
    mkdir -p "$HOME/.config/Nextcloud"
    ln -sf "$dotfiles_dir/.config/Nextcloud/sync-exclude.lst" "$HOME/.config/Nextcloud/sync-exclude.lst"
    ;;
esac
