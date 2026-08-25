#!/bin/bash

find /etc /usr /var -type f -name "conf.d" 2>/dev/null | while read path
do
    modified=$(echo "$path" | sed 's/\//-/g')
    echo "$modified"
done
