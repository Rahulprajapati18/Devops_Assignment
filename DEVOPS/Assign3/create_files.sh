#!/bin/bash

i=1

until [ $i -gt 10 ]
do
    touch "file_$i"
    ((i++))
done

echo "10 files created."
