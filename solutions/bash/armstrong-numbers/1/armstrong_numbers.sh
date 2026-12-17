#!/usr/bin/env bash

main () {
    declare -i sums=0
    number=$1
    length=${#number}
    for (( i=0; i<length; i++ )); do
        chars="${number:$i:1}" 
        sums+=$(( chars ** length )) 
    done

    value=$(( $sums == $number ))
    #echo "$sums"
    if [[ $value -eq 1 ]]; then
        echo "true"
    else
        echo "false"
    fi
}

main "$@"
