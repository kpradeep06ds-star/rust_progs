#!/usr/bin/env bash

multiply(){
    num=$1
    len=${#num}
    declare -i mulvalue=1
    for((i=0; i < len; i++)); do
        temp="${num:$i:1}"
        (( mulvalue*=temp ))
    done    
    echo "$mulvalue"
}
main () {
    
    number=$1
    cutoff=$2
    length=${#number}


    if (( cutoff > length )); then
        echo "span must not exceed string length"
        exit 1
    fi

    if (( cutoff <= 0 )); then
        echo "span must not be negative"
        exit 1
    fi

    if [[ ! "${number}" =~ ^[0-9]+$ ]]; then
        echo "digits input must only contain digits"
        exit 1
    fi

    slices=()
    declare -i length_array=0;

    for (( i=0 ; i < length; i++)); do
        if (( length - i  >= $cutoff )); then
            slices+=("${number:$i:$cutoff}")
            length_array+=1
        fi
    done
    
    declare -i maxvalue=0

    for (( i=0; i < length_array; i++ )); do
        tempvalue=$( multiply "${slices[$i]}" )

        if (( tempvalue >= maxvalue )); then
            maxvalue=$tempvalue
        fi
    done
    echo "$maxvalue"
}

main "$@"
