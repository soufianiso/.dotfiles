#!/bin/bash
xrandr --setprovideroutputsource NVIDIA-0 modesetting
xrandr --auto
exec dbus-launch --sh-syntax --exit-with-session i3
exec i3
