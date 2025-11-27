#!/bin/bash

# Start VNC server
vncserver :1
export DISPLAY=:1
echo "display variable set to $DISPLAY"

openbox-session &
$APP_COMMAND

wait
