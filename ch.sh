#!/bin/bash
echo $0 $1 $2
case $1 in
-h | --help)
echo "spravka"
exit
;;
-d | --directory)
d="$2"
;;
*)
if [[ -z "$1" && -z "$2" ]] ; then
d=$(pwd)
else
echo "no arguments"
exit
fi
;;
esac
if [[ -d "$d" ]]; then
a=$(lsof "$d" | awk '{print $9}' | sort | uniq)
if [[ -z "$a" ]]; then
echo "$(find "$d" -maxdepth 1 -type d)"
else
f2=0
for df in $(find "$d" -maxdepth 1 -type d); do
f1=0
for dl in $a ; do
if [[ "$df" == "$dl" ]]; then
f1=1
break
fi
done
if [[ f1 -eq 0 ]]; then
echo "$df"
f2=1
fi
done
fi
if [[ f2 -eq 0 && ! -z "$a" ]]; then
return 1
fi
else 
echo "no directory"
fi

