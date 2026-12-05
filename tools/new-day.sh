#!/usr/bin/env bash
set -e  # Exit immediately if any command fails

day='day'
BASE_DIR='/mnt/sdb1/Code/_AdventofCode/AdventofCode.2026-lua'

# get args as the names
if [[ -n $1 ]]; then
    day_number=$1
else
    read -p 'Day number? (0-24): ' day_number
fi

# create a new day folders
new_dir="$day$day_number"

mkdir -p "$BASE_DIR/$new_dir/inputs" 

# create a new day files
touch "$BASE_DIR/$new_dir/inputs/example.txt"
touch "$BASE_DIR/$new_dir/inputs/part1.txt"
# lua file
echo '#!/usr/bin/lua' > "$BASE_DIR/$new_dir/$new_dir.lua"
# empty puzzle file for me
touch "$BASE_DIR/$new_dir/puzzle.txt"