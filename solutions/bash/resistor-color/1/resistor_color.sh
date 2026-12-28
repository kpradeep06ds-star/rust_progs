#!/usr/bin/env bash
set -euo pipefail

main () {
    local subcommand=$1
    local -a resistorcode=("black" "brown" "red" "orange" "yellow" "green" "blue" "violet" "grey" "white")
    local -A resistor_value=();

    for(( i=0; i < 10; i++ )); do
        resistor_value[${resistorcode[$i]}]="${i}"
    done
    
    case "$subcommand" in 
        colors)
            printf "%s\n" "${resistorcode[@]}" 
            ;;
        code)
            local colors=$2
            echo "${resistor_value[$colors]}"
            ;;
    esac

}
main "$@"
