#!/bin/bash
echo $0 $1 $2 $3 $4
if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
echo "first parameter is the name of starting directory "
echo "second parameter is the inscription"
echo "third parameter is the name of final directory"
else
if [ -d $1 ]; then
cd "$1"
mkdir "$3"
for i in *.jpg; do
convert "$i" -stroke black -undercolor White -strokewidth 3 -font Times-Roman -pointsize 72 -fill DarkViolet -annotate +650+500 "$2" -set filename:currentfile '%t' "$3/%[filename:currentfile].jpg"
done 
else
echo "error"
fi
fi
