#!/bin/bash

result=`nslookup $1 $3`
mapfile -t output_lines <<< "$result"
if [[ "${output_lines[5]#Address: }" == "$2" || "${output_lines[7]#Address: }" == "$2" ]];then
	echo "Correct ip given."
else
	echo "Incorrect ip given. (found ${output_lines[5]#Address: } instead of $2)"
fi
