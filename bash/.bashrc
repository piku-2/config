# ============================================================================
# Bash interactive shell configuration (cross-environment)
# ============================================================================
# Managed by: ~/config (piku-2/config, GNU Stow package: bash)
# Policy:
#   - Keep bash as the login/interactive shell (do NOT migrate to zsh).
#   - Shared across 42 Tokyo, home server, and Omarchy.
#   - Do NOT edit /usr/share/omarchy/default/bash/rc; override below instead.
# ============================================================================

# Omarchy environment (OMARCHY_PATH + PATH), only on Omarchy machines
[[ -r /usr/share/omarchy/default/bash/env-bootstrap ]] && source /usr/share/omarchy/default/bash/env-bootstrap

# If not running interactively, don't do anything else (leave this above the rc source)
[[ $- != *i* ]] && return

# Load Omarchy defaults on Omarchy (includes cached starship init);
# on other environments (42 Tokyo, home server), initialize starship directly if installed.
if [[ -n "${OMARCHY_PATH:-}" && -r "$OMARCHY_PATH/default/bash/rc" ]]; then
  source "$OMARCHY_PATH/default/bash/rc"
elif command -v starship >/dev/null 2>&1; then
  eval "$(starship init bash)"
fi

# Add your own exports, aliases, and functions here.
#
# Make an alias for invoking commands you use constantly
# alias p='python'
