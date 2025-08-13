#!/bin/bash

xrandr --setprovideroutputsource NVIDIA-0 modesetting
xrandr --auto
exec i3
