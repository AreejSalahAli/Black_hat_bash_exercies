#!/bin/bash
if [ $# -ne 2 ]
then
    echo "Usage: $0 <Name> <Domain>"
    exit 1
fi

name=$1
domain=$2

if ping -c 4 "$domain" &> /dev/null
then
    status="Succeeded"
else
    status="Failed"
fi

touch result.csv
if [[ $? -eq 0 ]]
then
    echo "name,domain,status,date" > result.csv
    echo "${name},${domain},${status},$(date)" >> result.csv
fi
