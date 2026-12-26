#!/bin/bash
hyprctl eval 'hl.exec_cmd([[kitty --class weather --override font_size=8 -e sh -c '\''printf "\033[?25l"; wego; exec sleep infinity'\'']], { float = true, size = "835 560" })'
