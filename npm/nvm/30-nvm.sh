# NVM (see https://github.com/creationix/nvm)
export NVM_DIR="$HOME/.nvm"
if [ -d "/home/linuxbrew/.linuxbrew/opt/nvm" ]; then
    [ -s "/home/linuxbrew/.linuxbrew/opt/nvm/nvm.sh" ] && source "/home/linuxbrew/.linuxbrew/opt/nvm/nvm.sh"
    [ -s "/home/linuxbrew/.linuxbrew/opt/nvm/bash_completion" ] && source "/home/linuxbrew/.linuxbrew/opt/nvm/bash_completion"
fi
