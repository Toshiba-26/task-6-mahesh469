#!/bin/bash
log_file="$HOME/SECE/access_logs.txt"
declare -A job_apply_count
while read -r line
do
    ip=$(echo "$line" | awk '{print $1}')
    action=$(echo "$line" | awk '{print $2}')

    if [ "$action" = "job-apply" ]; then
        ((job_apply_count[$ip]++))
    fi
done < "$log_file"
echo "IPs with more than 5 job-apply actions:"
echo "--------------------------------------"
for ip in "${!job_apply_count[@]}"
do
    if [ "${job_apply_count[$ip]}" -gt 5 ]; then
        echo "$ip : ${job_apply_count[$ip]}"
    fi
done
