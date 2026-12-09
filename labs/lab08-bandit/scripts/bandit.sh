#!/usr/bin/env bash
set -euo pipefail

# Connects to a level of the OverTheWire Bandit game over SSH.
# Usage: ./bandit.sh <level>
# Example: ./bandit.sh 5   (connects as bandit5)

host="bandit.labs.overthewire.org"
port=2220
max_level=34

# Check 1: exactly one argument
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <level>   (level is a number from 0 to $max_level)" >&2
    exit 1
fi

level="$1"

# Check 2: the argument is a number (only digits, at least one)
if [[ ! "$level" =~ ^[0-9]+$ ]]; then
    echo "Error: level must be a number, got '$level'" >&2
    exit 2
fi

# Check 3: the number is in the game's range (10# reads it as decimal, so 08 works)
level=$((10#$level))
if (( level > max_level )); then
    echo "Error: level must be between 0 and $max_level, got $level" >&2
    exit 3
fi

user="bandit${level}"
echo "Connecting as $user to $host on port $port ..."
ssh "${user}@${host}" -p "$port"
