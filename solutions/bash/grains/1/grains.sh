#!/usr/bin/env bash

main () {
    if [[ "$1" != "total" ]]; then
        local number=$1
        if (( $number <= 0 || $number >= 65 )); then
            echo "Error: invalid input"
            exit 1;
        else
            echo "2^( $number - 1 )" | bc
        fi
    else
        echo "2^64 - 1" | bc
    fi
}

main "$@"
