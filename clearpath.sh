#!/bin/bash
echo $0 $1
if [ "$1" = "-h" ] || [ "$1" = "--help" ]; then
echo "-h or --help is help"
echo "The script outputs the cleared PATH"
else
IFS=:
path_answ=
for file in $PATH; do
if [[ ! -d $file ]]; then
continue
fi
resp=0
for f in $(find $file); do
if [[ -x $f ]]; then
resp=1
break
fi
done	    
if [[ $resp -eq 1 ]]; then
if [[ -z $path_answ ]]; then
path_answ=$file
else
path_answ=$path_answ':'$file
fi
fi
IFS=
done
echo $path_answ
fi
