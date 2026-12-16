#!/usr/bin/env bash
main () {
    allergic_array=("eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats")

    number=$1
    if [[ "$number" -ge 256 ]]; then
        echo "eggs"
        exit 0;
    fi
    rem=()
    while (( $number > 0 ));do 
        temprem=$(( $number % 2 ))
        rem+=("$temprem")
        number=$(( $number / 2 ))
    done 
    #echo "${rem[@]}"
    n=${#rem[@]}
    for (( i=0; i<$n; i++)); do
        temp=${rem[$i]}
        if (( $temp != 0 )); then
            echo "${allergic_array[$i]}"
        fi
    done
}

main "$@"

