# Write a function for arithmetic operators(+,-,*,/)

# Store input numbers:  
print("Enter two numbers:")
num1 = float(input('Enter first number: '))  
num2 = float(input('Enter second number: '))  
  
# Add two numbers  
print("Add two numbers:")
sum = num1 + num2  
# Subtract two numbers  
print("Subtract two numbers:")
min = num1 - num2  
# Multiply two numbers  
print("Multiply two numbers:")
mul = num1 * num2  
#Divide two numbers  
print("Divide two numbers:")
div = num1 / num2  

# Display the sum  
print("Display the sum:")
print('Sum is', sum)  
# Display the subtraction  
print("Display the subtraction:")
print('Subtraction is', min)  
# Display the multiplication  
print("Display the multiplication:")
print('Multiplication is', mul)  
# Display the division  
print("Display the division:")
print('Division is', div)  


# Write a method for increment and decrement operators(++, --)

# A sample use of increasing the variable value by one.
print("INCREMENT OPERATOR")
a = 0
a = a + 1
print('The value of a is', a)

# Use of increment operator
print("\nDECREMENT OPERATOR")
print("INCREMENTED FOR LOOP")
for i in range(0, 5):
   print(i)

#Use of decrement operator
print("\nDECREMENT OPERATOR")
print("\nDECREMENTED FOR LOOP")
for i in range(4, -1, -1):
   print(i)


# Write a program to find the two numbers equal or not.
print("EQUAL OR NOT")

a = input('Enter first number: ')
b = input('Enter second number: ')

if a == b:
    print("Both numbers are equal")
else:
    print("Both numbers are not equal")


# Program for relational operators (<,<==, >, >==)
print("RELATIONAL OPERATORS")

a = 4
b = 5

print(a < b)
print(a <= b)
print(a > b)
print(a >= b)
print(a == b)
print(a != b)


# Print the smaller and larger number.
print("LARGER AND SMALLER NUMBER")

a = float(input('Enter first number: '))
b = float(input('Enter second number: '))

#To print larger number
print("LARGER NUMBER")
if a > b: 
     print(a, "is greater")
else:
    print(b, "is greater")

#To print samller number
if a < b:
     print(a, "is smaller")
else:
    print(b, "is smaller")

    #outputs:
#     Enter two numbers:
# Enter first number: 2
# Enter second number: 4
# Add two numbers:
# Subtract two numbers:
# Multiply two numbers:
# Divide two numbers:
# Display the sum:
# Sum is 6.0
# Display the subtraction:
# Subtraction is -2.0
# Display the multiplication:
# Multiplication is 8.0
# Display the division:
# Division is 0.5
# INCREMENT OPERATOR
# The value of a is 1

# DECREMENT OPERATOR
# INCREMENTED FOR LOOP
# 0
# 1
# 2
# 3
# 4

# DECREMENT OPERATOR

# DECREMENTED FOR LOOP
# 4
# 3
# 2
# 1
# 0
# EQUAL OR NOT
# Enter first number: 9
# Enter second number: 3
# Both numbers are not equal
# RELATIONAL OPERATORS
# True
# True
# False
# False
# False
# True
# LARGER AND SMALLER NUMBER
# Enter first number: 2
# Enter second number: 4
# LARGER NUMBER
# 4.0 is greater
# 2.0 is smaller