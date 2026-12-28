#Author : Pedro Augusto (https://github.com/pedroasgDEV)
get_network_status() {
  local output=""
  local networks=($(ip -o -4 addr show | awk '{print $2"|"$4}' | cut -d/ -f1 | grep -vE 'lo|docker'))

  for net in $networks; do
    local iface=$(echo $net | cut -d'|' -f1)
    local ip=$(echo $net | cut -d'|' -f2)
    local item=""

    if [[ $iface == wl* || $iface == wlan* ]]; then
      item="%F{green} %f %F{white}$ip%f"
      
    elif [[ $iface == tun* || $iface == ppp* || $iface == wg* || $iface == tailscale* ]]; then
      item="%F{magenta} %f %F{white}$ip%f"
      
    elif [[ $iface == en* || $iface == eth* ]]; then
      item="%F{blue}󰈀 %f %F{white}$ip%f"
    fi

    if [[ -n "$item" ]]; then
      if [[ -z "$output" ]]; then
        output="$item"
      else
        output="$output %F{yellow}|%f $item"
      fi
    fi
  done

  if [[ -z "$output" ]]; then
    echo "%F{red}󱘖 Off%f"
  else
    echo "$output"
  fi
}

PROMPT='┌─[%F{blue} %~%f]
└─[%F{yellow}%n@%m%f] [$(get_network_status)] $(git_prompt_info)
λ '
