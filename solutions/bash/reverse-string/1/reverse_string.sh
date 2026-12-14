#!/usr/bin/env bash

main () {
local chars="$1"
local numiter=$(( ${#chars}-1 ))
for (( i=numiter; i>=0; i--)) ; do
    printf "%s" "${chars:i:1}"
done
}

main "$@"
