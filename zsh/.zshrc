# to speed up omz startup time
DISABLE_AUTO_UPDATE="true"
DISABLE_MAGIC_FUNCTIONS="true"
DISABLE_COMPFIX="true"
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH

# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes

# default theme
# ZSH_THEME="robbyrussell"
# minimalistic theme with git status on right side
ZSH_THEME="nicoulaj"
# ZSH_THEME="peepcode"
# ZSH_THEME="refined"
# ZSH_THEME="avit"
# ZSH_THEME="amuse"


# with prompt on the new line
# ZSH_THEME="gnzh"

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder
#
## OSC 133: mark prompt start so nvim's :terminal [[ / ]] can jump prompts
_osc133_prompt_start() { printf '\e]133;A\a' }
autoload -Uz add-zsh-hook
add-zsh-hook precmd _osc133_prompt_start

zstyle ':omz:plugins:nvm' lazy yes
# to show fzf-tab completion in floating tmux window
# zstyle ':fzf-tab:*' fzf-command ftb-tmux-popup

jwtd() {
    if [[ -x $(command -v jq) ]]; then
         jq -R 'split(".") | .[0],.[1] | @base64d | fromjson' <<< "${1}"
         echo "Signature: $(echo "${1}" | awk -F'.' '{print $3}')"
    fi
}

#
# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(
    git
    fzf
    # mvn
    gradle
    aws
    azure
    brew
    docker
    zsh-history-substring-search
    z
    terraform
    nvm
    zoxide
    fzf-tab
    dotenv
    docker-compose
)

FPATH="$(brew --prefix)/share/zsh/site-functions:$HOME/.zsh/completions:${FPATH}"
if [ -f "$HOME/.secrets.zsh" ]; then
  source "$HOME/.secrets.zsh"
fi
[ -f ~/work/.zshrc.work ] && source ~/work/.zshrc.work
source $ZSH/oh-my-zsh.sh
source $HOME/work/.scripts

# User configuration

# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
path+=($HOME/bin)
path+=($HOME/.local/bin)
path+=($HOME/go/bin)
path+=(/Applications/IntelliJ\ IDEA.app/Contents/MacOS)
path+=(/usr/local/sessionmanagerplugin/bin)

alias vim='nvim'
alias v='nvim'
# alias mvn='mvn-color'
alias cls='clear'
alias lg='lazygit'
alias cat='bat'
alias ll='ls -la'

bindkey '^P' history-substring-search-up
bindkey '^N' history-substring-search-down

export EDITOR='nvim'
export VISUAL='nvim'
export MANPAGER='nvim +Man!'
export MANWIDTH=999
export XDG_CONFIG_HOME="$HOME/.config"

export TESTCONTAINERS_RYUK_DISABLED=false
export TESTCONTAINERS_DOCKER_SOCKET_OVERRIDE=/var/run/docker.sock
export TESTCONTAINERS_HOST_OVVERRIDE=$(colima ls -j | jq -r '.address')
export DOCKER_HOST="unix://${HOME}/.config/colima/default/docker.sock"
export DISABLE_TELEMETRY=1 

eval "$(zoxide init zsh)"
eval "$(fzf --zsh)"
enable-fzf-tab
# [ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"

# machine-specific zsh config (per-laptop): see ~/.zshrc.local
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"


# Added by Antigravity CLI installer
export PATH="/Users/volodymyrmasliy/.local/bin:$PATH"
