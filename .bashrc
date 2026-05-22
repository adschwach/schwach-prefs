# ~/.bashrc: executed by bash(1) for non-login shells.
# see /usr/share/doc/bash/examples/startup-files (in the package bash-doc)
# for examples
BASHRC_LOADED_COUNT=$((BASHRC_LOADED_COUNT+1))
if [[ "${BASHRC_LOADED_COUNT}" != "1" ]]; then
    echo "Loading .bashrc (${BASHRC_LOADED_COUNT})"
fi

# If not running interactively, don't do anything
case $- in
    *i*) ;;
      *) return;;
esac

# don't put duplicate lines or lines starting with space in the history.
# See bash(1) for more options
HISTCONTROL=ignoreboth

# append to the history file, don't overwrite it
shopt -s histappend

# for setting history length see HISTSIZE and HISTFILESIZE in bash(1)
HISTSIZE=10000
HISTFILESIZE=20000

# check the window size after each command and, if necessary,
# update the values of LINES and COLUMNS.
shopt -s checkwinsize

# If set, the pattern "**" used in a pathname expansion context will
# match all files and zero or more directories and subdirectories.
#shopt -s globstar

# make less more friendly for non-text input files, see lesspipe(1)
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# set variable identifying the chroot you work in (used in the prompt below)
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# set a fancy prompt (non-color, unless we know we "want" color)
case "$TERM" in
    xterm-color|*-256color) color_prompt=yes;;
esac

# uncomment for a colored prompt, if the terminal has the capability; turned
# off by default to not distract the user: the focus in a terminal window
# should be on the output of commands, not on the prompt
#force_color_prompt=yes

if [ -n "$force_color_prompt" ]; then
    if [ -x /usr/bin/tput ] && tput setaf 1 >&/dev/null; then
	# We have color support; assume it's compliant with Ecma-48
	# (ISO/IEC-6429). (Lack of such support is extremely rare, and such
	# a case would tend to support setf rather than setaf.)
	color_prompt=yes
    else
	color_prompt=
    fi
fi

if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# If this is an xterm set the title to user@host:dir
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
*)
    ;;
esac

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# colored GCC warnings and errors
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'

# Alias definitions.
# You may want to put all your additions into a separate file like
# ~/.bash_aliases, instead of adding them here directly.
# See /usr/share/doc/bash-doc/examples in the bash-doc package.

if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# enable programmable completion features (you don't need to enable
# this, if it's already enabled in /etc/bash.bashrc and /etc/profile
# sources /etc/bash.bashrc).
if ! shopt -oq posix; then
  if [ -f /usr/share/bash-completion/bash_completion ]; then
    . /usr/share/bash-completion/bash_completion
  elif [ -f /etc/bash_completion ]; then
    . /etc/bash_completion
  fi
fi

#########################! END DEFAULT BASRC !#########################





#########################! SCHWACH BASHRC !#########################

# Source global definitions
if [ -f /etc/bashrc ]; then
	. /etc/bashrc
fi

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions

##### Git ####
PS1='\[\033]0;$TITLEPREFIX:${PWD//[^[:ascii:]]/?}\007\]\n\[\033[32m\]\u@\h \[\033[35m\]$MSYSTEM \[\033[33m\]\w\[\033[36m\]`__git_ps1`\[\033[0m\]\n$ '
GIT_PS1_SHOWCOLORHINTS=1
alias gits="git status"
alias gitss="git status --short"
alias gitp="git pull"
alias gitps="git pull && git status"
alias gitd="git diff"
alias gitba="git branch -a"
alias gitsubmodget="git submodule init && git submodule update"
function github-here {
    local fetch_origin=$(git remote -v | grep fetch)
    local host_url=$(echo $fetch_origin | grep -Po '(?<=@).*(?=:)')
    local org_fragment=$(echo $fetch_origin | grep -Po '(?<=:).*(?=\/)')
    local proj_fragment=$(echo $fetch_origin | grep -Po '(?<=\/).*(?=.git)')
    local proj_url="https://${host_url}/${org_fragment}/${proj_fragment}"
    
    #echo "DEBUG: Will open: ${proj_url}"

    # TODO: Currently this only works in WSL, as it relies on `wslview` - Should make this work across any distribution or silly macos
    wslview $proj_url
}

function gitda {
    git diff $*
    read -n 1 -s -r -p "Stage for Commit? (Any key or CTRL+C to abort)"
    git add $*
}

##### Git Prompt ####
if [[ ! -f ~/git-prompt.sh ]]; then 
  echo "Downloading 'git-prompt.sh'"
  curl -sS https://raw.githubusercontent.com/git/git/master/contrib/completion/git-prompt.sh -o ~/git-prompt.sh
fi
source ~/git-prompt.sh

##### General ####
PATH+=:~/bin
alias cls="clear"
alias rcedit="vim ~/.bashrc"
alias rcreload="source ~/.bashrc"
alias env="env | sort"
alias envg="env | grep"
alias histg="history | grep"
alias keywait="read -n 1 -s -r -p \"Press any key to continue...\""

function calc-average {
    expr $(IFS=+; echo "$((${*}))") \/ $#
}

# General: Color echo/print
color_black='\e[30m'
color_red='\e[31m'
color_green='\e[32m'
color_brown='\e[33m'
color_blue='\e[34m'
color_purple='\e[35m'
color_cyan='\e[36m'
color_yellow='\e[1;33m'
color_white='\e[1;37m'
color_dark_gray='\e[1;30m'
color_light_red='\e[1;31m'
color_light_green='\e[1;32m'
color_light_blue='\e[1;34m'
color_light_purple='\e[1;35m'
color_light_cyan='\e[1;36m'
color_light_gray='\e[37m'
color_orange='\e[38;5;202m'
color_light_orange='\e[38;5;214m'
color_bold='\033[1m'
color_reset='\033(B\033[m'
color_NC='\033[0m' # No Color

# Color Print Function
function printf_color { printf "${1}${2}${color_NC}\n" ${@: 3}; }

# Color Function Aliases
alias printf-black='printf_color ${color_black}'
alias printf-red='printf_color ${color_red}'
alias printf-green='printf_color ${color_green}'
alias printf-brown='printf_color ${color_brown}'
alias printf-blue='printf_color ${color_blue}'
alias printf-purple='printf_color ${color_purple}'
alias printf-cyan='printf_color ${color_cyan}'
alias printf-yellow='printf_color ${color_yellow}'
alias printf-white='printf_color ${color_white}'
alias printf-dark-gray='printf_color ${color_dark_gray}'
alias printf-light-red='printf_color ${color_light_red}'
alias printf-light-green='printf_color ${color_light_green}'
alias printf-light-blue='printf_color ${color_light_blue}'
alias printf-light-purple='printf_color ${color_light_purple}'
alias printf-light-cyan='printf_color ${color_light_cyan}'
alias printf-light-gray='printf_color ${color_light_gray}'
alias printf-orange='printf_color ${color_orange}'
alias printf-light-orange='printf_color ${color_light_orange}'
alias printf-bold='printf_color ${color_bold}'
function echo-red { printf "${color_red}$@${color_NC}\n"; }
function echo-green { printf "${color_green}$@${color_NC}\n"; }
function echo-yellow { printf "${color_yellow}$@${color_NC}\n"; }
function echo-blue { printf "${color_cyan}$@${color_NC}\n"; }

# check the window size after each command and, if necessary, update the values of LINES and COLUMNS.
shopt -s checkwinsize

# TODO: Needs work, returns invalid json on empty responses and HTML responses
export JCURLFORMAT='{"urlEffective":"%{url_effective}","contentType":"%{content_type}","httpCode":%{http_code},"timeTotal":%{time_total},"timeNameLookup":%{time_namelookup},"timeConnect":%{time_connect},"timePretransfer":%{time_pretransfer},"timeStarttransfer":%{time_starttransfer},"sizeDownload":%{size_download},"sizeUpload":%{size_upload},"sizeHeader":%{size_header},"sizeRequest":%{size_request},"speedDownload":%{speed_download},"speedUpload":%{speed_upload}}'
# function jcurl {
#     result=$(curl -sS --write-out ${JCURLFORMAT} $@)
#     result_body=$(echo ${result%curlstats=*})
#     result_status=$(echo ${result##*curlstats=})

#     if [[ "$?" -ne 0 ]]; then 
#         echo $result_body 
#     else
#        echo "{\"result\":${result_body}${result_status}"
#     fi    
# }

function jcurl {
    local result=$(curl -sS --write-out ${JCURLFORMAT} $@)

    if [[ "$?" -ne 0 ]]; then 
        echo $result_body 
    else
       echo "${result}" | jq -s
    fi   
}

# General with System Specific Settings
uname_sys=$(uname -s)                              # Detect System (Linux or Darwin)
command -v wsl.exe > /dev/null;  is_wsl=$(echo $?) # Detect if system is WSL machine

if [[ "$uname_sys" == "Linux" ]]; then

    # Do for ALL Linux Systems
    alias timestampMilli='echo $(($(date +%s%N)/1000000))'
    alias timestamp='timestampMilli'

    # Do for WSL Systems Only
    if [[ $is_wsl -eq 0 ]]; then 
        # 1. Clipboard
        alias clip='clip.exe' ##TODO: Should implement a .schwach_functions file, source it, and make this a function
    else
    # Do for NON-WSL Linux Systems
        # 1. Clipboard
        alias clip='xsel -b'  ##TODO: Should implement a .schwach_functions file, source it, and make this a function
    fi
fi

if [[ "$uname_sys" == "Darwin" ]];then
    alias timestampMilli='date +%s000'
    alias timestamp='timestampSecMilli'
    command -v gdate >/dev/null 2>&1 && { 
        alias timestampMilli='echo $(($(gdate +%s%N)/1000000))'
        alias timestamp='timestampMilli'
    }
fi
alias oneMinMs="expr 1000 \* 60"
alias oneHourMs="expr 1000 \* 60 \* 60"
alias oneDayMs="expr 1000 \* 60 \* 60 \* 24"
alias oneWeekMs="expr 1000 \* 60 \* 60 \* 24 \* 7"
alias oneMinAgo="expr $(timestamp) - $(oneMinMs)"
alias oneHourAgo="expr $(timestamp) - $(oneHourMs)"
alias oneDayAgo="expr $(timestamp) - $(oneDayMs)"
alias oneWeekAgo="expr $(timestamp) - $(oneWeekMs)"

function tsdate {
    if [[ "$uname_sys" == "Linux" ]]; then
        date -d @$(  echo "(${1} + 500) / 1000" | bc)
    else
        echo "No implementation for uname_sys: ${uname_sys}"
    fi
}


##### HTTP ####
export MIME_JSON="application/json"
function decode-jwt {
    local decoded_jwt_json="[]"
    local jwt_token=$1

    # If the passed string is an Auth Header, strip it down to the JWT only
    if [[ $jwt_token = Authorization:\ Bearer\ * ]]; then 
        jwt_token=${jwt_token#Authorization:\ Bearer\ }
    fi
    
    while [ "$jwt_token" != "$iter" ] ; do 
        # echo "!loop!"
        local iter=${jwt_token%%.*}
        local jwt_token="${jwt_token#$iter.}"

        local json_element=$(printf '%s' "$iter")
        # echo "ELEM: ${json_element}"

        # Skip the last element, which should be a signature that we cannot decode
        if [ "$jwt_token" != "$iter" ]; then
            local decoded_json_element=$(echo ${json_element} | base64 -d)
            # echo "DECODED: ${decoded_json_element}"
            decoded_jwt_json=$(echo "${decoded_jwt_json}" | jq ". + [${decoded_json_element}]")
        fi
    done
    
    echo ${decoded_jwt_json}
}

##### Bash History ####
HISTCONTROL=ignoreboth # don't put duplicate lines or lines starting with space in the history. See bash(1) for more options
HISTSIZE=10000
HISTFILESIZE=20000
shopt -s histappend # append to the history file, don't overwrite it

# Reloading the rc file and environments can begin appending the history -a/-c/-r commands repetitively, causing terminal slowdowns
# To avoid this issue, store the original prompt command in a separate variable once, then use it when setting PROMPT_COMMAND
if [ -z ${ORIGINAL_PROMPT_COMMAND+x} ]; then 
    # echo "The var ORIGINAL_PROMPT_COMMAND is not set! Setting both PROMPT_COMMAND & ORIGINAL_PROMPT_COMMAND"
    export PROMPT_COMMAND="history -a; history -c; history -r; $PROMPT_COMMAND"
    export ORIGINAL_PROMPT_COMMAND="${PROMPT_COMMAND}"

# else
    # echo "ORIGINAL_PROMPT_COMMAND already set!"
fi

##### Docker ####
#alias docker="sudo docker" # Unecessary if user is added to docker group and current group id is set to the docker group https://docs.mattermost.com/developer/dev-setup-centos-7.html
alias docker-stop-all-containers='docker stop $(docker ps -aq)'
alias docker-rm-all-containers='docker rm $(docker ps -aq)'
alias docker-rm-all-images='docker rmi $(docker images -q)'
alias docker-rm-stopped-containers='docker rm $(docker ps -aq -f status=exited -f status=dead)'
alias docker-rm-untagged-images='docker rmi $(docker images -qa -f "dangling=true")'

##### JSON & JQ #####
#TODO: Add the snake_case to camel_case JQ defs here somehow, or perhaps store them separately in Schwach-Profile? - https://stackoverflow.com/questions/40366520/replacing-underscores-in-json-using-jq
export JQ_K8S_DEPLOYMENT_IMAGE_PATH='.spec.template.spec.containers[].image'
function json-snakecase-to-camelcase {
    tmp_json_file="/tmp/${FUNCNAME[0]}_$(timestamp).json"
    jq 'map_keys(snake_to_camel)' $1 > $tmp_json_file && mv $tmp_json_file $1
}
alias jqc='jq --compact-output'

# Take the given file, sort its fields alphabetically by name, pretty-print it and rewrite the file
function json-sort-format {
    #TODO: Could implement flags/arguments to control Sort, compact, etc - Just doing most common use-case for now

    tmp_json_file="/tmp/${FUNCNAME[0]}_$(timestamp).json"
    jq -S . "$1" >  $tmp_json_file && mv $tmp_json_file $1
}

# Take the given file, sort its fields alphabetically by name, pretty-print it and rewrite the file
function json-file-pretty-print {
    tmp_json_file="/tmp/${FUNCNAME[0]}_$(timestamp).json"
    jq . "$1" >  $tmp_json_file && mv $tmp_json_file $1
}

##### K8s ####

# If kubectl is installed, get completion from command
if [[ $(command -v cowsay > /dev/null) -eq 0 ]]; then
    source <(kubectl completion bash)
fi
# source ~/.k8s-completion
# TODO: Add Check for .k8s-completion file
function kx-rollout {
    if [[ -z "$1" ]]; then echo "Missing deployment!"; return; fi
    kubectl patch deployment ${1} -p '{"spec":{"template":{"metadata":{"labels":{"rolloutTimestamp":"'"$(timestamp)"'"}}}}}'
}

function kx-get-deployment-image {
    # TODO: Add verification of arg
    # TODO: Get deployment json to variable and check for existence? May not buy us anything
    # TODO: See if it is possible to get tab-completion working for functions like this one
    kubectl get deployment -o json "${1}" | jq "${JQ_K8S_DEPLOYMENT_IMAGE_PATH}"
}

# function kx-rollout-with-image {
#     if [[ -z "$1" ]]; then echo "Missing deployment!"; return; fi
#     if [[ -z "$2" ]]; then echo "Missing deployment image!"; return; fi
#     kubectl patch deployment ${1} -p '{"spec":{"template":{"spec":{"containers":[{"name":"tap-user-management-service","image":"'"${2}"'"}]},"metadata":{"labels":{"rolloutTimestamp":"'"$(timestamp)"'"}}}}}'
# }

function k8s-get-active-replicaset {
    kubectl get replicaset --selector app=${1} --sort-by {.metadata.creationTimestamp} -o json | jq -r '.items | last | .metadata.name' -r
}
function k8s-get-replicaset-image {
    kubectl get replicaset ${1} -o json | jq -r .spec.template.spec.containers[0].image
}
function k8s-get-active-replicaset-image-name {
    k8s-get-replicaset-image $(k8s-get-active-replicaset ${1})
}

function k8s-get-pod-env {
    kubectl get pod $1 -o json | jq '.spec.containers[].env'
}

function k8s-get-pod-spec {
    kubectl get pod $1 -o json | jq '.spec'
}

##### Fun ####
export CHICAGOSTARS="✶ ✶ ✶ ✶"
export ASCII_SHRUG="¯\_(ツ)_/¯"

# Apt Packages: cowsay fortune-mod fortunes fortunes-de
command -v cowsay > /dev/null;  cowsay_presence=$(echo $?)
command -v fortune > /dev/null; fortune_presence=$(echo $?)
if [[ $cowsay_presence -eq 0 && $fortune_presence -eq 0 ]]; then 
  cowsay $(fortune)
fi

# Maven
function mvn-update-pom-versions {
    mvn versions:set -DnewVersion=$1 -DgenerateBackupPoms=false
}
function mvn-use-dependency-version {
    mvn versions:use-dep-version -Dincludes=$1 -DdepVersion=$2 -DforceVersion=true -DgenerateBackupPoms=false
}
alias mvn-get-current-pom-version='mvn org.apache.maven.plugins:maven-help-plugin:2.1.1:evaluate -Dexpression=project.version | grep -v "Downloading\|Downloaded\|INFO"'

##### Additional RCs #####
source ~/.wslrc

### Notes & Documentation

# TO FIX HOME/END KEYS IN MAC TERMINAL
# Go to Terminal Preferences > Profiles > Keyboard and enter the following mappings. (No modifier, send string to terminal)
#    home :: \033OH
#    end :: \033OF
# https://jeffmikels.org/posts/how-to-fix-home-and-end-keys-in-the-mac-terminal/
