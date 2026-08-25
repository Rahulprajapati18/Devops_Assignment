#!/bin/bash

empty=0
short=0
long=0

for file in *.txt
do
    lines=$(cat "$file" | wc -l)

    if [ $lines -eq 0 ]; then
        echo "$file is empty"
        ((empty++))
    elif [ $lines -le 5 ]; then
        echo "$file is a short file"
        ((short++))
    else
        echo "$file is a long file"
        ((long++))
    fi
done

echo
echo "Empty files: $empty"
echo "Short files: $short"
echo "Long files: $long"
