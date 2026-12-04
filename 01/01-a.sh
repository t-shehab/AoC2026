#!/bin/bash

product=1
sort puzzle_input.txt > sorted.txt
declare -A numbers

function extract_equals()
{
    current=0
    count_current=1
    while IFS= read -r number; do
        if [[ $number -eq $current ]]; then
            ((count_current++))
        else
            numbers["${current}"]="$count_current"
            current="$number"
            count_current=1
        fi
    done < sorted.txt
}

extract_equals

three_most_common=$(for k in ${!numbers[@]}; do echo "${k}: ${numbers[$k]}"; done | sort -hr -t: -k2 | head -n3 | cut -d":" -f1)

for n in $three_most_common; do
    ((product *= n))
done

echo $product
