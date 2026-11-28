# =========================================================
# Plugins
# =========================================================
# Oh my zsh
# local ZSH_CUSTOM="$HOME/.oh-my-zsh/custom/plugins"

# normal zsh
ZSH_CUSTOM="${ZDOTDIR:-$HOME/.config/zsh}/plugins"

 _zplugin_load() {
   local plugin_path="${ZSH_CUSTOM}/${2}"
   if [[ ! -d "$plugin_path" ]]; then
     mkdir -p "$ZSH_CUSTOM"
     echo "Installing ${2}..."
     git clone --depth=1 "https://github.com/${1}/${2}" "$plugin_path" \
       || { echo "ERROR: failed to install ${2}" >&2; return 1; }
   fi
#   not needed for oh my zsh
   source "${plugin_path}/${2}.plugin.zsh"
 }
 
 zplugin-update() {
   local dir
   for dir in "${ZSH_CUSTOM}"/*/; do
     echo "Updating ${dir:t}..."
     git -C "$dir" pull --ff-only
   done
 }
 
 _zplugin_load jeffreytse zsh-vi-mode
 _zplugin_load zdharma-continuum fast-syntax-highlighting
 _zplugin_load zsh-users zsh-autosuggestions
 _zplugin_load zsh-users zsh-history-substring-search

## only needed for oh my zsh
# plugins=( 
#     zsh-autosuggestions
#     zsh-history-substring-search
#     zsh-vi-mode
# )
