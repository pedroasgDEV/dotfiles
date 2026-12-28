#!/bin/sh

# Ícones compatíveis com a sua JetBrainsMono Nerd Font configurada
ICON_AIRPLANE=""
ICON_ETHERNET="󰈀"
ICON_WIFI="󰤨"
ICON_DISCONNECTED="󰤮"
ICON_VPN=""

# Verifica se a rede foi desligada (modo avião) pelo network_toggle.sh
if [ "$(nmcli networking)" = "disabled" ]; then
    echo "$ICON_AIRPLANE"
    exit 0
fi

output=""

# Itera sobre todas as interfaces de rede, ignorando a interface de loopback (lo)
for iface in $(ls /sys/class/net | grep -v '^lo$'); do
    # Verifica se o estado é UP ou UNKNOWN
    if (ip link show "$iface" | grep -E -q "state (UP|UNKNOWN)") && \
       (ip addr show "$iface" | grep -q "inet "); then
        
        IP_ADDRESS=$(ip addr show "$iface" | grep "inet " | awk '{print $2}' | cut -d'/' -f1)
        
        # Verifica o tipo de interface para definir o ícone correto
        if echo "$iface" | grep -Eq '^(tun|tap|wg|ppp)'; then
            # É uma interface VPN (OpenVPN, WireGuard, etc)
            output="$output $ICON_VPN $IP_ADDRESS"
        elif [ -d "/sys/class/net/$iface/wireless" ]; then
            # É uma interface sem fio (wireless)
            output="$output $ICON_WIFI $IP_ADDRESS"
        else
            # É uma interface cabeada (ethernet)
            output="$output $ICON_ETHERNET $IP_ADDRESS"
        fi
    fi
done

if [ -z "$output" ]; then
    echo "$ICON_DISCONNECTED"
else
    # Remove o espaço extra no início da string
    echo "${output# }"
fi
