#!/bin/bash

current_state=$(cat /home/bvgross/.config/estou-ocupado/state)

clear

if [[ $current_state == "true" ]]; then
  echo -e "\e[1;31m Você está ocupado\e[0m"
  echo
  echo "Deseja relaxar?"
else
  echo -e "\e[1;32m Você está ralaxando\e[0m"
  echo
  echo "Concentrar?"
fi

read -p "[y/exit]: " answer

if [[ "$answer" =~ ^[Yy]$ ]]; then
  /home/bvgross/.local/bin/estou-ocupado.sh
elif [[ "$answer" =~ ^[Ee][Xx][Ii][Tt]$ ]]; then
  exit 0
fi

/home/bvgross/.local/bin/estou-ocupado-cli.sh
