# Write a program to print “Bright IT Career” ten times using for loop.
print("Print 'Bright IT Career' ten times using for loop:")
for i in range(10):
    print("Bright IT Career")


# Write a program to print 1 to 20 numbers using the while loop.
print("Print 1 to 20 numbers using the while loop:")

i = 1
while i <= 20:
    print(i)
    i = i + 1


# Program to equal operator and not equal operators.
print("Program to equal operator and not equal operators:")

a = 5
b = 10

print(a == b)
print(a != b)


# Write a program to print the odd and even numbers.
print("Print the odd and even numbers:")
print("Even Numbers:")
for i in range(1, 11):
    if i % 2 == 0:
        print(i, end=" ")

print("\nOdd Numbers:")
for i in range(1, 11):
    if i % 2 != 0:
        print(i, end=" ")
print()


# Write a program to print largest number among three numbers.
print("Print largest number among three numbers:")

a = 40
b = 50
c = 90

if a > b and a > c:
    print("Largest number is:", a)
elif b > a and b > c:
    print("Largest number is:", b)
else:
    print("Largest number is:", c)


# Write a program to print even number between 10 and 20 using while.
print("Print even number between 10 and 20 using while:")

n = 10
print("Even Numbers Between 10 to 20:", end=" ")

while n <= 20:
    if n % 2 == 0:
        print(n, end=" ")
    n = n + 1
print()


# Write a program to print 1 to 10 using the do-while loop statement.
print("Print 1 to 10 using the do-while loop statement:")

i = 1
print("Print 1 to 10 using the do-while loop statement:", end=" ")

while True:
    print(i, end=" ")
    i = i + 1
    if i > 10:
        break
print()


# Write a program to find Armstrong number or not.
print("Find Armstrong number or not:")

num = int(input("Enter a number to check if its armstrong or not: "))

temp = num
total = 0

while temp > 0:
    digit = temp % 10
    total = total + digit * digit * digit
    temp = temp // 10

if num == total:
    print("Armstrong number")
else:
    print("Not an Armstrong number")


# Write a program to find the prime or not.
print("Find the prime or not:")

num = int(input("Enter any number to check prime number or not: "))

if num > 1:
    for i in range(2, num):
        if num % i == 0:
            print("Not a prime number")
            break
    else:
        print("Prime number")
else:
    print("Not a prime number")


# Write a program to palindrome or not.
print("Check palindrome or not:")

n = int(input("Enter number to check palindrome or not: "))

temp = n
rev = 0

while n > 0:
    d = n % 10
    rev = rev * 10 + d
    n = n // 10

if temp == rev:
    print("Palindrome")
else:
    print("Not palindrome")


# Program to check whether a number is EVEN or ODD.
print("Check whether a number is EVEN or ODD:")

x = int(input("Enter Number to check is EVEN or ODD: "))

if x % 2 == 0:
    print("Even")
else:
    print("Odd")


    #output:
#     Print 'Bright IT Career' ten times using for loop:
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Bright IT Career
# Print 1 to 20 numbers using the while loop:
# 1
# 2
# 3
# 4
# 5
# 6
# 7
# 8
# 9
# 10
# 11
# 12
# 13
# 14
# 15
# 16
# 17
# 18
# 19
# 20
# Program to equal operator and not equal operators:
# False
# True
# Print the odd and even numbers:
# Even Numbers:
# 2 4 6 8 10
# Odd Numbers:
# 1 3 5 7 9
# Print largest number among three numbers:
# Largest number is: 90
# Print even number between 10 and 20 using while:
# Even Numbers Between 10 to 20: 10 12 14 16 18 20
# Print 1 to 10 using the do-while loop statement:
# Print 1 to 10 using the do-while loop statement: 1 2 3 4 5 6 7 8 9 10
# Find Armstrong number or not:
# Enter a number to check if its armstrong or not: 9
# Not an Armstrong number
# Find the prime or not:
# Enter any number to check prime number or not: 2
# Prime number
# Check palindrome or not:
# Enter number to check palindrome or not: 4
# Palindrome
# Check whether a number is EVEN or ODD:
# Enter Number to check is EVEN or ODD: 5
# Odd