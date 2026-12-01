#!/bin/bash

cat /etc/hosts | while read -r ip host
do
	nslookupresult=`nslookup $host 8.8.8.8`
	mapfile -t output_lines <<< "$nslookupresult"
	if [ -n "${output_lines[5]}" ];then
		if [[ "${output_lines[5]#Address: }" != "$ip" && "${output_lines[7]#Address: }" != "$ip" ]];then
			echo "Bogus ip for $host in /etc/hosts (nslookup returned ${output_lines[5]#Address: } instead of $ip)"
		fi
	fi
done
