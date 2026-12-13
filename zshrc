source "$XYZ_ZSH_CONFIG/xyz.zsh"

export DOCKER_HOST="unix://$HOME/.colima/docker.sock"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# nvm
export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" --no-use # This loads nvm, without auto-using the default version

alias assume=". assume"

# Work
export PATH="$PATH:$HOME/krakenflex/ves/development/scripts/bin"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

export GRADLE_HOME="$HOME/.sdkman/candidates/gradle/current"

# aliases

# Refresh Homebrew, upgrade packages, clean old files, and list remaining updates.
alias brewup="brew update && brew upgrade && brew cleanup && brew outdated"

alias there-is-nothing-in-opencode="opencode session list --format json | jq -r '.[].id' | xargs -n1 opencode session delete
"
