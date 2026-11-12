#!/usr/bin/env zsh
# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
# plugins=(git brew osx sublime kubectl kube-ps1)
plugins=(brew copyfile copypath direnv docker git kubectl helm macos web-search)

source $ZSH/oh-my-zsh.sh

# Load the shell dotfiles, and then some:
# * ~/.aliases      Shell aliases
# * ~/.functions    Helper functions
# * ~/.dockerfunc   Docker specific helper functions
# * ~/.exports      Export environment variables
# * ~/.extra        Other setting that MUST NOT be committed
# * ~/.path         Extend `$PATH`. Always loaded last.
#
# ~/.exports and ~/.path are also sourced from ~/.zprofile (login shells);
# this loop covers non-login interactive shells. Sourcing them twice is safe:
# .exports only assigns exported variables, and .path de-duplicates via
# `typeset -U`, so PATH entries are replaced rather than stacked.
for file in ~/.{aliases,functions,dockerfunc,exports,extra,path}; do
    [ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;

# load fzf
[ -f "${HOME}/.fzf.zsh" ] && source "${HOME}/.fzf.zsh"

# google-cloud-sdk completions
[ -f "${HOMEBREW_PREFIX}/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/completion.zsh.inc" ] \
	&& source "${HOMEBREW_PREFIX}/Caskroom/google-cloud-sdk/latest/google-cloud-sdk/completion.zsh.inc"

# mise
if command -v mise > /dev/null; then
    eval "$(mise activate zsh)"
fi

# https://starship.rs
if command -v starship > /dev/null ; then
	eval "$(starship init zsh)"
fi

# vscode shell integration (manual)
# [[ "$TERM_PROGRAM" == "vscode" ]] && . "$(code --locate-shell-integration-path zsh)"
if [[ "$TERM_PROGRAM" == "vscode" ]]; then
    source "/Applications/Visual Studio Code.app/Contents/Resources/app/out/vs/workbench/contrib/terminal/common/scripts/shellIntegration-rc.zsh"
fi

# worktrunk shell integration
if command -v wt >/dev/null 2>&1; then eval "$(command wt config shell init zsh)"; fi
