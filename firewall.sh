#!/bin/bash

echo "Flushing existing iptables rules..."
sudo iptables -F

echo "Allowing all traffic on the loopback interface (lo)..."
sudo iptables -A INPUT -i lo -j ACCEPT

echo "Allowing incoming HTTP traffic on port 80 (for curl and local web servers)..."
sudo iptables -A INPUT -p tcp --dport 80 -j ACCEPT

echo "Setting default policy for INPUT chain to DROP (block all other incoming traffic)..."
sudo iptables -P INPUT DROP

echo "Current iptables rules:"
sudo iptables -L -n --line-numbers
