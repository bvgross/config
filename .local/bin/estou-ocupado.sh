#!/bin/bash

# Path to the file where the state is stored
STATE_FILE="/home/bvgross/.config/estou-ocupado/state"

# Check if the state file exists; if not, initialize it to "false"
if [[ ! -f $STATE_FILE ]]; then
    echo "false" > $STATE_FILE
fi

# Read the current state
current_state=$(cat $STATE_FILE)

# Toggle the state
if [[ $current_state == "true" ]]; then
    echo "false" > $STATE_FILE
    echo "State is now false"
else
    echo "true" > $STATE_FILE
    echo "State is now true"
fi
