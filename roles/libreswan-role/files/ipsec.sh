#!/bin/bash

cd /root
ipsec initnss
cmd=$(ipsec newhostkey 2>&1 | awk -F': ' '/The public key can be displayed using:/ {print $2; exit}')
cmd1=$(eval $cmd | tail -n 1)
cmd2=$(echo $cmd1 | sed 's/left/right/')

 sed -i "s|leftrsasigkey=.*|$cmd1|" /etc/ipsec.d/ipsec-VPN.conf 
 sed -i "s|rightrsasigkey=.*|$cmd2|" /client-dir/ipsec-VPN.conf 
