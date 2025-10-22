#!/bin/bash
echo $0 $1
case $1 in
-h | --help)
echo "spravka"
exit
;;
*)
if [[ ! -z "$1" ]]; then
file="$1"
else
echo "no argument"
exit
fi
;;
esac
if [[ $(file --mime-type "$file") == "$file: text/plain" ]]; then
arr=()
arr2=()
for j in $(cat "$1" | cut -d '=' -f 1 ); do
arr2+=( "$j" )
done
for i in $(cat "$1" | cut -d '=' -f 2 | tr -d ' '); do
f=0
s=$(echo "$i" | grep "s" | wc -l)
min=$(echo "$i" | grep "min" | wc -l)
h=$(echo "$i" | grep "h" | wc -l)
d=$(echo "$i" | grep "d" | wc -l)
mm=s=$(echo "$i" | grep "mm" | wc -l)
sm=$(echo "$i" | grep "sm" | wc -l)
dm=$(echo "$i" | grep "dm" | wc -l)
m=$(echo "$i" | grep "m" | wc -l)
km=$(echo "$i" | grep "km" | wc -l)
mg=$(echo "$i" | grep "mg" | wc -l)
g=$(echo "$i" | grep "g" | wc -l)
kg=$(echo "$i" | grep "kg" | wc -l)
t=$(echo "$i" | grep "t" | wc -l)
if [[ "$min" != 0 ]]; then
m=0
fi
if [[ "$sm" != 0 ]]; then
s=0
m=0
fi 
if [[ "$mg" != 0 || "$kg" != 0 ]]; then
g=0
m=0
fi
if [[ "$dm" != 0 ]]; then
d=0
m=0
fi
if [[ $(echo "$s"+"$min"+"$h"+"$d" | bc) == 1 && $(echo "$sm"+"$mm"+"$m"+"$dm"+"$km" | bc) == 0 && $(echo "$mg"+"$g"+"$kg"+"$t" | bc) == 0 ]]; then
f=1
arr+=( $(echo "$i" | sed -e 's/s/*1/g' -e 's/min/*60/g' -e 's/h/*3600/g' -e 's/d/*86400/g') )
fi
if [[ $(echo "$s"+"$min"+"$h"+"$d" | bc) > 1 && $(echo "$sm"+"$mm"+"$m"+"$dm"+"$km" | bc) == 0 && $(echo "$mg"+"$g"+"$kg"+"$t" | bc) == 0 ]]; then
f=1 
str=$(echo "$i" | sed -e 's/s/*1+/g' -e 's/min/*60+/g' -e 's/h/*3600+/g' -e 's/d/*86400+/g')
if [[ "$str" =~ "++" || "$str" =~ "+-" ]]; then
str=$(echo "$str" | sed -e 's/++/+/g' -e 's/+-/-/g')
fi
arr+=( $(echo $str | sed 's/.$//') )
fi
if [[ $(echo "$sm"+"$mm"+"$m"+"$dm"+"$km" | bc) == 1 && $(echo "$s"+"$min"+"$h"+"$d" | bc) == 0 && $(echo "$mg"+"$g"+"$kg"+"$t" | bc) == 0 ]]; then
f=1
arr+=( $(echo "$i" | sed -e 's/mm/*0.001/g' -e 's/sm/*0.01/g' -e 's/dm/*0.1/g' -e 's/km/*1000/g' -e 's/m/*1/g') )
fi
if [[ $(echo "$sm"+"$mm"+"$m"+"$dm"+"$km" | bc) > 1 && $(echo "$s"+"$min"+"$h"+"$d" | bc) == 0 && $(echo "$mg"+"$g"+"$kg"+"$t" | bc) == 0 ]]; then
f=1 
str=$(echo "$i" | sed -e 's/mm/*0.001+/g' -e 's/sm/*0.01+/g' -e 's/dm/*0.1+/g' -e 's/km/*1000+/g' -e 's/m/*1+/g')
if [[ "$str" =~ "++" || "$str" =~ "+-" ]]; then
str=$(echo "$str" | sed -e 's/++/+/g' -e 's/+-/-/g')
fi
arr+=( $(echo $str | sed 's/.$//') )
fi
if [[ $(echo "$mg"+"$g"+"$kg"+"$t" | bc) == 1 && $(echo "$s"+"$min"+"$h"+"$d" | bc) == 0 && $(echo "$sm"+"$mm"+"$m"+"$dm"+"$km" | bc) == 0 ]]; then
f=1
arr+=( $(echo "$i" | sed -e 's/mg/*0.000001/g' -e 's/kg/*1/g' -e 's/t/*100/g' -e 's/g/*0.001/g') )
fi
if [[ $(echo "$mg"+"$g"+"$kg"+"$t" | bc) > 1 && $(echo "$s"+"$min"+"$h"+"$d" | bc) == 0 && $(echo "$sm"+"$mm"+"$m"+"$dm"+"$km" | bc) == 0 ]]; then
f=1 
str=$(echo "$i" | sed -e 's/mg/*0.000001+/g' -e 's/kg/*1+/g' -e 's/t/*100+/g' -e 's/g/*0.001+/g')
if [[ "$str" =~ "++" || "$str" =~ "+-" ]]; then
str=$(echo "$str" | sed -e 's/++/+/g' -e 's/+-/-/g')
fi
arr+=( $(echo $str | sed 's/.$//') )
fi
if [[ "$f" == 0 ]]; then
arr+=("$i")
fi
done
c=0
for x in ${arr[@]}; do
let c++
if [[ "$x" == *[a-z]* ]]; then
echo "error in "$c" line"
exit
fi
done
for a in ${!arr[@]}; do
echo "${arr2["$a"]}"'='"$(echo "${arr["$a"]}" | bc)"
done
else
echo "no argument"
fi
