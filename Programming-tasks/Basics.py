# Write a program to print your name.
print("Kashish")


# Write a program for a Single line comment and multi-line comments.

# this is a single line comment

'''
this is a multi line comment
it can be written in many lines
just for explanation
'''

print("Multi-line commenting")


# Define variables for different Data Types int, Boolean, char, float, double and print on the Console.
print("Data types in Python:")

a = -5
print("Type of a:", type(a))

b = False
print("Type of b:", type(b))

c = 5.0
print("Type of c:", type(c))

d = 'H'
print("Type of d:", type(d))

e = "Hello"
print("Type of e:", type(e))


# Define the local and Global variables with the same name and print both variables and understand the scope of the variables.
print("Global and Local variables in Python:")

a = 5   # global variable

def f():
    # using global a
    print("global a inside f():")
    print("Inside f():", a)

def g():
    a = 2   # local variable
    print("Inside g():", a)

def h():
    global a
    a = 4   # changing global a
    print("Inside h():", a)


print("Global:", a)

f()
print("Global:", a)

g()
print("Global:", a)

h()
print("Global:", a)


#output:
# Constructor in Python
# Kashish
# Constructor in object of class B
# KG
# public data member
# protected data member
# private data member
# Constructor in Python
# Protected member function
# Private member function
# Public function to access private function
# Function to access protected method
# Creating object of derived class
# Calling functions
# Name: Kashish
# Roll: 5
# Branch: CSE