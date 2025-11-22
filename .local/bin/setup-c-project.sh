#!/bin/bash

# Check the actual directory and store in a variable
CURRENT_DIR=$(pwd)

# Check if the correct number of arguments are provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <project_directory>"
    exit 1
fi

# Create project directory structure
PROJECT_DIR=$1
SRC_DIR="$PROJECT_DIR/src"
OBJECTS_DIR="$PROJECT_DIR/objects"

mkdir -p "$SRC_DIR" "$OBJECTS_DIR"

# Create a main.c file in the src directory
cat << 'EOF' > "$SRC_DIR/main.c"
#include <stdio.h>

int main() {
    printf("Hello, World!\n");
    return 0;
}
EOF

# Copy the template Makefile from a specific directory
TEMPLATE_MAKEFILE_PATH="/home/bvgross/Programacao/templateC/Makefile"
MAKEFILE_PATH="$PROJECT_DIR/Makefile"

cp "$TEMPLATE_MAKEFILE_PATH" "$MAKEFILE_PATH"

# Interactively ask for input variables
read -p "Enter project name: " PROJ_NAME
read -p "Enter compiler (e.g., gcc): " CC
read -p "Enter compiler flags (leave blank to use default flags): " CC_FLAGS

# Default compiler flags
DEFAULT_FLAGS="-c         \
-O0        \
-gdwarf-2  \
-std=c99   \
-Wall      \
-pedantic"

# Use default flags if none provided
if [ -z "$CC_FLAGS" ]; then
    CC_FLAGS="$DEFAULT_FLAGS"
fi

# Replace the placeholders in the Makefile with the input values
# Using mktemp to avoid permission issues
TEMP_MAKEFILE=$(mktemp)
sed "s/PROJ_NAME=\"NOME DO PROJETO\"/PROJ_NAME=\"$PROJ_NAME\"/; s/CC=gcc/CC=$CC/; s|CC_FLAGS=-c\s*\\\n\s*-O0\s*\\\n\s*-gdwarf-2\s*\\\n\s*-std=c99\s*\\\n\s*-Wall\s*\\\n\s*-ansi\s*\\\n\s*-pedantic|CC_FLAGS=$CC_FLAGS|" "$MAKEFILE_PATH" > "$TEMP_MAKEFILE"
mv "$TEMP_MAKEFILE" "$MAKEFILE_PATH"

echo "Project setup complete."

# Use the tm script to enter tmux on the created directory
tm "$CURRENT_DIR/$PROJECT_DIR"
