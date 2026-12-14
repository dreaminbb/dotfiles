# ==============================================================================
# Environment & PATH
# ==============================================================================
typeset -U path PATH fpath FPATH

export BUN_INSTALL="$HOME/.bun"
export PICO_SDK_PATH="$HOME/SDK/pico/pico-sdk"
export EDITOR="nvim"
export CMAKE_PREFIX_PATH="/opt/homebrew/opt/llvm"
export FZF_DEFAULT_COMMAND='fd --type f'

path=(
  "$HOME/.rbenv/shims"
  "$HOME/.local/bin"
  "$BUN_INSTALL/bin"
  "/opt/homebrew/opt/arm-gcc-bin@14/bin"
  "/Applications/ArmGNUToolchain/15.2.rel1/arm-none-eabi/bin"
  $path
)

# ==============================================================================
# Cache helper for slow init/completion scripts
# ==============================================================================
_ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/zsh"
_ZSH_COMP_DIR="$_ZSH_CACHE_DIR/completions"
[[ -d "$_ZSH_COMP_DIR" ]] || mkdir -p "$_ZSH_COMP_DIR"

# Cache `eval "$(cmd ...)"` output and regenerate only when the binary updates
_zsh_cached_eval() {
  local name=$1 bin=$2
  shift 2
  local bin_path="${commands[$bin]}"
  [[ -n "$bin_path" ]] || return 1
  local cache="$_ZSH_CACHE_DIR/${name}.zsh"
  if [[ ! -s "$cache" || "$bin_path" -nt "$cache" ]]; then
    "$bin_path" "$@" >| "$cache" 2>/dev/null
  fi
  source "$cache"
}

# Cache completion scripts in fpath so compinit lazy-loads them on <Tab>
if [[ -n "${commands[uv]}" ]]; then
  _uv_comp="$_ZSH_COMP_DIR/_uv"
  if [[ ! -s "$_uv_comp" || "${commands[uv]}" -nt "$_uv_comp" ]]; then
    "${commands[uv]}" generate-shell-completion zsh >| "$_uv_comp" 2>/dev/null
  fi
  unset _uv_comp
fi

# Register completion directories before oh-my-zsh runs compinit
fpath=("$_ZSH_COMP_DIR" $fpath)
[[ -s "$HOME/.bun/_bun" ]] && fpath=("$HOME/.bun" $fpath)

# ==============================================================================
# Shell Options & Completion Style
# ==============================================================================
setopt auto_cd
zstyle ':completion:*:default' menu select=1

# ==============================================================================
# Oh My Zsh (optimized: no duplicate compinit, no unused theme, no compfix)
# ==============================================================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="" # Prompt is managed by starship
DISABLE_AUTO_UPDATE="true"
ZSH_DISABLE_COMPFIX="true"
plugins=(git zsh-autosuggestions)
source "$ZSH/oh-my-zsh.sh"

# ==============================================================================
# Lazy-loaded / Fast-initialized Tools
# ==============================================================================
# rbenv: shims are already in PATH; define wrapper without slow startup rehash
export RBENV_SHELL=zsh
rbenv() {
  local command="${1:-}"
  (( $# > 0 )) && shift
  case "$command" in
    rehash|shell)
      eval "$(command rbenv "sh-$command" "$@")"
      ;;
    *)
      command rbenv "$command" "$@"
      ;;
  esac
}

# thefuck: lazy-load on first `fuck` invocation (avoids Python startup cost)
fuck() {
  unfunction fuck
  eval "$(thefuck --alias)"
  fuck "$@"
}

# Cached tool hooks
_zsh_cached_eval zoxide zoxide init zsh
_zsh_cached_eval direnv direnv hook zsh
_zsh_cached_eval starship starship init zsh

# ==============================================================================
# Keybindings & FZF Widgets
# ==============================================================================
# vi motion
bindkey -v

# fzf の設定を読み込む
[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh

# ファイルパス補完ウィジェット
fzf-file-path() {
  local selected_file
  selected_file=$(find . -maxdepth 3 | fzf)
  if [[ -n "$selected_file" ]]; then
    LBUFFER+="$selected_file"
  fi
  zle reset-prompt
}
zle -N fzf-file-path
bindkey '^T' fzf-file-path

# ==============================================================================
# Functions & Aliases
# ==============================================================================
function config() {
  local dir=$(\ls -1 ~/.config | fzf)
  [[ -z "$dir" ]] && return
  (cd "$HOME/.config/$dir" && nvim .)
}

function pj() {
  local dir=$(ls "$HOME/Developer" | fzf)
  [[ -z "$dir" ]] && return
  cd "$HOME/Developer/$dir"
  nvim
}

t-fzf() {
  tmux a -t "$(tmux ls | cut -d: -f1 | fzf)"
}

v-f() {
  nvim "$(fzf)"
}

alias g='git'
alias wat="system_profiler SPPowerDataType | grep Wattage"
alias t="tmux"
alias update='brew update && brew upgrade  && brew cleanup && rustup update && brew autoremove && brew cleanup -s && bun upgrade'
alias ls='lsd  --long --all'
alias E="exit"
alias v="nvim"
alias lg="lazygit"
alias esp-idf='source "/Users/shin/.espressif/tools/activate_idf_v6.1.sh"'

# ==============================================================================
# Syntax Highlighting (must be sourced at the very end of .zshrc)
# ==============================================================================
_ZSH_HL="${HOMEBREW_PREFIX:-/opt/homebrew}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"
[[ -r "$_ZSH_HL" ]] && source "$_ZSH_HL"
unset _ZSH_HL _ZSH_CACHE_DIR _ZSH_COMP_DIR
unset -f _zsh_cached_eval

# ==============================================================================
# FZF history
# ==============================================================================
source <(fzf --zsh)
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory
fastfetch

# herdr-automatic-rename: live tab naming hook
for _f in $HOME/.config/herdr/plugins/github-installations/herdr-automatic-rename-*/*/checkout/shell/hook.zsh(N) \
          $HOME/.config/herdr/plugins/github/herdr-automatic-rename-*/shell/hook.zsh(N); do
  source $_f; break
done
