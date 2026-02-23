# Terminal Readability Audit — .zshrc additions
# These snippets go into ~/.zshrc at the indicated locations.

# --- Replace hardcoded tokens (top of file, before PATH exports) ---
# Source secrets from separate file (tokens, API keys)
[[ -f ~/.env.secrets ]] && source ~/.env.secrets

# --- After plugins=(...) block, before `source $ZSH/oh-my-zsh.sh` ---
# Make autosuggestions more visible (default fg=8 is too dim on dark themes)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=60'
