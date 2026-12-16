#!/usr/bin/env bash
main () {

    let parameters_count="$#"

    allergic_array=("eggs" "peanuts" "shellfish" "strawberries" "tomatoes" "chocolate" "pollen" "cats")

    number=$1
    if [[ "$number" -ge 256 ]]; then
        number=$(( $number % 256 ))
    fi
    rem=()
    while (( $number > 0 ));do 
        temprem=$(( $number % 2 ))
        rem+=("$temprem")
        number=$(( $number / 2 ))
    done 
    #echo "${rem[@]}"
    n=${#rem[@]}
    output=()
    for (( i=0; i<$n; i++)); do
        temp=${rem[$i]}
        if (( $temp != 0 )); then
            output+=("${allergic_array[$i]}")
        fi
    done 
    if (( $parameters_count == 2 )); then
        echo "${output[*]}"
    else if (( $parameters_count == 3 )); then
        target=$3
            if [[ " ${output[*]} " =~ " ${target} " ]]; then
                echo "true"
            else
                echo "false"
            fi
        fi
    fi

}

main "$@"

