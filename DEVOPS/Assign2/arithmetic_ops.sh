#!/bin/bash

name="Rahul"
number=100
current_date=$(date)

read -p "Enter first number: " num1
read -p "Enter second number: " num2

sum=$((num1 + num2))
difference=$((num1 - num2))
product=$((num1 * num2))
quotient=$((num1 / num2))
modulus=$((num1 % num2))

echo
echo "========== ARITHMETIC SUMMARY =========="
echo "Name          : $name"
echo "Integer       : $number"
echo "Current Date  : $current_date"
echo "First Number  : $num1"
echo "Second Number : $num2"
echo "Sum           : $sum"
echo "Difference    : $difference"
echo "Product       : $product"
echo "Quotient      : $quotient"
echo "Modulus       : $modulus"
echo "========================================"
