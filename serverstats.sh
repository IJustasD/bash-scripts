#!/bin/bash
echo "------------------------------------------------------------------------------"
echo "Uptime"


uptime


echo "------------------------------------------------------------------------------"
echo "CPU Usage"    

top -b -n 1 | grep "Cpu(s)" | tail -n 1 | awk '{print "CPU Usage: " $2 + $4 "%"}' 


echo "------------------------------------------------------------------------------"
echo "Memory Usage"

free | awk '/Mem:/ {printf "Used: %.1f%%  Free: %.1f%%\n", $3/$2*100, $4/$2*100}'

echo "------------------------------------------------------------------------------"
echo "Disk Usage"



df -h /


echo "------------------------------------------------------------------------------"
echo "Top 5 Memory Consuming Processes"


ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%mem | head -n 6



echo "------------------------------------------------------------------------------"

echo "Top 5 CPU Consuming Processes"

ps -eo pid,ppid,cmd,%mem,%cpu --sort=-%cpu | head -n 6

echo "------------------------------------------------------------------------------"


echo "Operating System"

grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2


echo "------------------------------------------------------------------------------"






