#!/bin/sh

ICON_ON="󰂯"
ICON_OFF="󰂲"

if bluetoothctl --timeout 2 show < /dev/null | grep -q "Powered: yes"; then
    connected_devices=$(bluetoothctl --timeout 2 devices Connected < /dev/null | grep -c "^Device")
    
    if [ "$connected_devices" -gt 0 ]; then
        echo "$ICON_ON $connected_devices"
    else
        echo "$ICON_ON"
    fi
else
    echo "$ICON_OFF"
fi
