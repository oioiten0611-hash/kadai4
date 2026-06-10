#!/bin/bash

if [ $# -ne 2 ]; then
    echo "Error: Two arguments are required." >&2
    exit 1
fi

for arg in "$1" "$2"; do
    if [[ ! "$arg" =~ ^[1-9][0-9]*$ ]]; then
        echo "Error: Arguments must be positive integers." >&2
        exit 1
    fi
done

a=$1
b=$2

while [ $b -ne 0 ]; do
    remainder=$((a % b))
    a=$b
    b=$remainder
done

echo $a
exit 0
