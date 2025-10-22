#!/bin/bash
echo $0 $1
if [[ "$1" == "-h" || "$1" == "--help" ]]; then
echo "The only parameter is the name of the file with the extension"
echo "The file must be in the same directory as the script"
echo "The script will display the most popular resource on the server"
else
if [[ -f $1 ]]; then
if [[ $(file --mime-type "$1") == "$1: text/plain" ]]; then
cut -d '|' -f 4 "$1" | sort | uniq -c | cut -d ' ' -f 7-9 | sort -r | cut -d ' ' -f 3 | head -n 1
else
echo "error"
fi
else
echo "error"
fi
fi
