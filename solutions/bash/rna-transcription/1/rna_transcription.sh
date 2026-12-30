#!/usr/bin/env bash

set -euo pipefail

main () {

    local -A mapping=( ["G"]="C" ["C"]="G" ["T"]="A" ["A"]="U")
    local number="${1:-}"

    local length=${#number}
    local string=""
    local slice=""

    if [[ "$number" == "" ]]; then
        exit 0
    fi

    
    # Invalid nucleotide detected.
    for (( i=0; i<length; i++ )); do
        slice=${number:$i:1}
        
        if [[ ! -v mapping[$slice] ]]; then
            echo "Invalid nucleotide detected."
            exit 1;
        else
            string+="${mapping[$slice]}"
        fi
    done
    echo "$string"

}
main "$@"
