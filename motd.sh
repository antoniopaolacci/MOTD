#!/bin/bash

echo "System scan in progress... please wait."

# Some variables
user=$(whoami)
system=$(uname)
kernel=$(uname -r)
uptime=$(uptime -p)
host=$(hostname)
cpu=$(cat /proc/cpuinfo | grep "model name" | sed 's/[^,:]*://g')
memavailable=$(cat /proc/meminfo | grep "MemAvailable" | sed 's/[^*,:]*://g' | sed 's/^ *//g')
memfree=$(cat /proc/meminfo | grep "MemFree" | sed 's/[^*,:]*://g' | sed 's/^ *//g')
logo=$(curl -s https://raw.githubusercontent.com/antoniopaolacci/MOTD/main/ubuntu.txt)
linux=$(cat /etc/*-release | grep "PRETTY" | cut -c13-)
manufacturer=$(dmidecode -s system-manufacturer)
model=$(dmidecode -s system-product-name)
serialnumber=$(dmidecode -s system-serial-number)
ip=$(ifconfig eth0 |awk '/inet / {print $2}'|tr -d 'inet ')
cpucount=$(dmidecode -t4 |awk '/Populated/ {print $2}'|wc -l)

# Some functions 

get_logo(){
        echo "$logo" 
        echo
}

get_address(){
   echo "IP:| ""$ip"":|" >> tempfile.txt
}

get_linux(){
   echo "Linux:| ""$linux"":|" >> tempfile.txt
}

get_user(){
        echo "User:|" $user"@"$system":|" >> tempfile.txt 
}

get_hostname(){
        echo "Host:|" $host":|" >> tempfile.txt   
}

get_kernel(){
        echo "Kernel:|" $kernel":|" >> tempfile.txt 
}

get_machineinfo(){
        echo "Manufacter:|" $manufacturer"-"$model"-"$serialnumber":|" >> tempfile.txt 
}

get_uptime(){
        echo "Uptime:|" $uptime":|" >> tempfile.txt   
}

get_cpu(){
        echo "CPU:|" $cpu "n."$cpucount":|" >> tempfile.txt
}

get_memory(){
        echo "Memory:|" $memfree"/"$memavailable":|" >> tempfile.txt
}


# Run all the functions in this order

get_logo
get_address
get_linux
get_user
get_hostname
get_machineinfo
get_kernel
get_uptime
get_cpu
get_memory

# Display it
cat tempfile.txt | column -s":" -t
echo

# Cleanup
rm tempfile.txt
