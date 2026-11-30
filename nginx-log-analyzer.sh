#!/bin/bash

log="${1:-nginx-access.log}"

top5() {

    sort | uniq -c | sort -rn | head -n 5 | sed -E 's/^ *([0-9]+) (.*)/\2 - \1 requests/'

}

echo "Top 5 IP adresses with the most requests:"
awk '{print $1}' "$log" | top5 
echo 

echo "Top 5 most requested paths:"
awk '{print $7}' "$log" | top5
echo 

echo "Top 5 response status codes"
awk '$9 ~ /^[0-9]+$/ {print $9}' "$log" | top5
echo

echo "Top 5 user agents"
awk -F'"' '{print $6}' "$log" | top5