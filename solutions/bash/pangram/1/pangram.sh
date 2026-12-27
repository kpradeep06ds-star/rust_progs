#!/usr/bin/env bash
main () {
    sentences=${1,,}
    alphabets=({a..z})
    chars=${#sentences}
    declare -A sets
    flag="false"

    for((i=0; i<chars; i++)); do
        charvalue=${sentences:i:1}
        if [[ $charvalue =~ [a-z] ]]; then
            sets[$charvalue]+=1
        fi
    done
    # echo $chars
    # echo ${alphabets[@]}
    # echo ${!sets[@]}
    charcount=${#sets[@]}
    # echo $charcount
    
    if [[ $charcount -eq 26 ]]; then
        echo "true"
    else
        echo "false"
    fi


}
main "$@"
