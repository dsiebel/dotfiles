#!/usr/bin/env zsh

# Load the shell dotfiles that are required for non-interactive shells as well:
# * ~/.exports      Export environment variables
# * ~/.path         Prepend user/tool dirs after /etc/zprofile ran path_helper.
#                   Additive, so inherited entries (venv, OrbStack, mise) survive.
for file in ~/.{exports,path}; do
    [ -r "$file" ] && [ -f "$file" ] && source "$file";
done;
unset file;

# Added by OrbStack: command-line tools and integration
source ~/.orbstack/shell/init.zsh 2>/dev/null || :

## Mise
# Login profiles get shims only. ~/.zshrc then runs full activation, which
# puts real tool dirs ahead of the shim dirs (activate_shims=true, default).
# `not_found_auto_install=false` in the global config additionally drops the
# shim dirs unless a lazy tool is declared.
# See: https://mise.jdx.dev/dev-tools/shims.html#keep-shims-out-of-mise-activate
if command -v mise > /dev/null; then
    eval "$(mise activate zsh --shims)"
fi
