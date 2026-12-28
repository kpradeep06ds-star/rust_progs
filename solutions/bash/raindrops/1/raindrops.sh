#!/usr/bin/env bash
set -euo pipefail


main () {


    local number=$1

    local divisible_by3=$(( $number % 3 ))
    local divisible_by5=$(( $number % 5 ))
    local divisible_by7=$(( $number % 7 ))
    
    if [[ $number -eq 1 ]]; then
        echo "1"
        return
    fi

    local value=""

    if [[ "${divisible_by3}" -eq 0 ]];then
        value="Pling"
    fi

    if [[ "${divisible_by5}" -eq 0 ]];then
        value=${value}"Plang"
    fi

    if [[ "${divisible_by7}" -eq 0 ]];then
        value=${value}"Plong"
    fi

    if [[ $value == "" ]]; then
        [[ "$divisible_by3" -ne 0 && "$divisible_by5" -ne 0 && "$divisible_by7" -ne 0 ]] && echo "${number}"
    fi

    echo $value

    # echo "${divisible_by3}"
    # echo "${divisible_by5}"
    # echo "${divisible_by7}"
}

main "$@"
