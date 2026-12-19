#!/usr/bin/env bash
main () {


    if (( $# != 2 )); then
        echo "Usage: hamming.sh <string1> <string2>"
        exit 1;
    fi


    declare -i sums=0
    local text1=$1
    local text2=$2

    local length1=${#text1}
    local length2=${#text2}
    if [[ "${length1}" -eq "${length2}" ]]; then
        for (( i=0; i < $length1; i++ )); do
            left=${text1:i:1}
            right=${text2:i:1}
            if [[ "${left}" != "${right}" ]]; then
                sums+=1
            fi
        done
    else
        echo "strands must be of equal length"
        exit 1;
    fi

    echo "$sums"
}
main "$@"
