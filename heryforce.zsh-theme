figlet -f ~/.local/fonts/starwars.flf SAL

setopt PROMPT_SUBST
autoload -Uz vcs_info
zstyle ':vcs_info:git:*' formats '%b'

ip4=$(/sbin/ip -o -4 addr list enp10s0 | awk '{print $4}' | cut -d/ -f1)

precmd() { 
    vcs_info
    ref="${vcs_info_msg_0_}"

    if [[ -z ${ref} ]]; then
        branchInfo="%F{green}%5~%f"
    elif [[ $ref == *"master"* ]] || [[ $ref == *"main"* ]]; then
        branchInfo=$'%F{green}%3~%f %K{red}%F{white}\ue0a0 MAIN%f%k'
    else
        branchInfo=$'%F{green}%3~%f %F{blue} \ue0a0'
        branchInfo="${branchInfo} ${ref}%f"
    fi

    PS1=$'${branchInfo} %(?.%F{green}.%F{red})❯%f '

    if [ $timer ]; then
        timer_show=$(($SECONDS - $timer))
        RPROMPT="%F{cyan}${timer_show}s %{$reset_color%}"
        unset timer
    else
        RPROMPT=""
    fi
    RPROMPT="${RPROMPT} %F{yellow}%D %*%f %F{green}${ip4}%f"
}

preexec() {
  timer=${timer:-$SECONDS}
}