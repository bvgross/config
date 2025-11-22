#!/bin/bash

rofi -show power-menu -modi power-menu:"/home/bvgross/.local/bin/rofi-power-menu" -theme-str 'window {width: 10em; height: 265px; border-radius: 25px;} listview {lines: 6;} entry {enabled: false;} element {children: [element-text];} element-text {font: "Clear Sans Bold 12";}' -location 3 -yoffset 65 -xoffset -9 -hover-select true -me-select-entry Shift+MousePrimary -me-accept-entry MousePrimary
