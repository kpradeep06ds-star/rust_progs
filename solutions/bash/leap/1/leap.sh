#!/usr/bin/env bash

main () {
    if [[ -z $1 ]]; then
        echo "Usage: leap.sh <year>"
        exit 1;
    fi
    

    if [[ $# -ne 1 ]]; then
        echo "Usage: leap.sh <year>"
        exit 1;
    fi

    if [[ "$1" =~ ^[+-]?[0-9]+\.[0-9]+$ || "$1" =~ [^0-9]+ ]] ; then
        echo "Usage: leap.sh <year>"
        exit 1;
    fi

    number=$1
    if (( ${number}%400 ==  0 )) || (( (( ${number}%4 == 0 )) && (( ${number}%100 != 0 )) )) ;then
        echo "true"
    else 
        echo "false"
    fi
}

main "$@"
