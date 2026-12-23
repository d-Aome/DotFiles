# Lazy-loaded nvm (NVM_DIR is set in 00-env.zsh)
# Define a function to load NVM on demand
load_nvm() {
    [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
}

# Create "dummy" functions that load the real NVM when called
nvm() { unset -f nvm node npm npx; load_nvm; nvm "$@" }
node() { unset -f nvm node npm npx; load_nvm; node "$@" }
npm() { unset -f nvm node npm npx; load_nvm; npm "$@" }
npx() { unset -f nvm node npm npx; load_nvm; npx "$@" }
