#!/bin/bash
hyprctl eval 'hl.exec_cmd([[kitty --class fast -e sh -c '\''printf "\033[?25l"; fast --upload; exec sleep infinity'\'']], { float = true, size = "250 100", center = true })'
