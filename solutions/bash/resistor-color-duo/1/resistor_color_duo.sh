#!/usr/bin/env bash

main () {
    local -A resistor_value=(['black']=0 ['brown']=1 ['red']=2 
        ['orange']=3 ['yellow']=4 ['green']=5 ['blue']=6
        ['violet']=7 ['grey']=8 ['white']=9
    )
    local sums=""
    for i in "${@:1:2}"; do
        if [[ -v resistor_value[$i] ]]; then
            sums+="${resistor_value[$i]}"
        else
            echo "invalid color"
            exit 1
        fi
    done

    echo $(( "10#${sums}" ))
}
main "$@"
