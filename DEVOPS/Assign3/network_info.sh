#!/bin/bash

echo "IPv4:"

ip -4 addr show | grep "inet " | awk '{print $2}'

echo

echo "Mask:"

ip -4 addr show | grep "inet " | awk '{print $2}' | cut -d/ -f2

echo

echo "Broadcast:"

ip -4 addr show | grep "inet " | awk '{print $4}'
