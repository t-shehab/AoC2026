#!/bin/bash

product=1
sort puzzle_input.txt > /tmp/sorted.txt
declare -A numbers

function extract_equals()
{
    current=0
    count_current=1
    while IFS= read -r number; do
        if [[ $number -eq $current ]]; then
            ((count_current++))
        else
            if [[ $current -ne 0 ]]; then
                numbers["${current}"]="$count_current"
            fi
            current="$number"
            count_current=1
        fi
    done < /tmp/sorted.txt

    # enter last entry, because not triggered by the else block
    numbers["${current}"]="$count_current"
}

extract_equals

# uncomment as needed:

# day 1.1
# three_most_or_least_common=$(for k in ${!numbers[@]}; do echo "${k}: ${numbers[$k]}"; done | sort -hr -t: -k2 | head -n3 | cut -d":" -f1)

# day 1.2
three_most_or_least_common=$(for k in ${!numbers[@]}; do echo "${k}: ${numbers[$k]}"; done | sort -h -t: -k2 | head -n3 | cut -d":" -f1)

for n in $three_most_or_least_common; do
    ((product *= n))
done

echo $product
