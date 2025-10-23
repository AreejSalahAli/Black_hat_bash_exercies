#!/bin/bash
if [ $# -ne 2 ]
then
    echo "Usage: $0 argument1 argument2"
    exit 1
fi

first_name="$1"
last_name="$2"

touch output.txt
if [ $? -ne 0 ]
then
    echo "Unable to create new file"
    exit 1
fi

if [ -e output.txt ]
then
    date +"%d-%m-%Y" > output.txt
    echo "Full name: $first_name $last_name" >> output.txt
    echo "File created successfully: output.txt"
fi
cp output.txt backup.txt
if [ $? -ne 0 ]
then
    echo "Unable to make backup file"
    exit 1
fi

if [ -e backup.txt ]
then
    echo ""
    echo "Backup file created successfully: backup.txt"
    echo ""
    echo "cat output.txt"
    cat output.txt
    echo ""
    echo "cat backup.txt"
    cat backup.txt
fi
