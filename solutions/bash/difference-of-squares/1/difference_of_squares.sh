#!/usr/bin/env bash

squares_sum(){
    number=$1
    num=$(( number*( number + 1 )/2 ))
    output=$(( num ** 2 ))
    echo "$output"
}

sum_of_squares(){
    number=$1
    num=$(( number*( number + 1 )*( 2*number + 1 )/6 ))
    echo "$num"
}
difference() {
    number=$1
    output1=$( squares_sum $number )
    output2=$( sum_of_squares $number )
    output3=$(( $output1 - $output2 ))
    echo "$output3"
}

if [[ "$1" == "difference" ]];then
    echo $( difference "$2" )
elif [[ "$1" == "sum_of_squares" ]];then
    echo $( sum_of_squares "$2" )
elif [[ "$1" == "square_of_sum" ]];then
    echo  $( squares_sum "$2" )
fi
