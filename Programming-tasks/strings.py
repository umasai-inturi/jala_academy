# Different ways creating a string.

print("Different ways creating a string:")
s = 'Hello'
print(s)

print(  "Using single quotes to create a string:", s)
s = "Hello"
print(s)

print("Using double quotes to create a string:", s)
s1 = '''World'''
print(s1)

print("Using triple quotes to create a string:", s1)
s2 = """Welcome to
the world of Python"""
print(s2)
print()



# Concatenating two strings using + operator
print("Concatenating two strings using + operator:")
new_str = s + s1
print("Concatenated two different strings:", new_str)
print()


# Finding the length of the string.
print("Finding the length of the string:")
print
print("length of the string:", len(new_str))
print()


# Extract a string using Substring.

# Searching in strings using index()
print("Searching in strings using index():")
name = "kashish"
sub1 = "ish"
sub2 = "h"

print("Position of ish:", name.index(sub1))
print("Position of h:", name.index(sub2))
print()


# Matching a String Against a Regular Expression With matches().
print("Matching a String Against a Regular Expression With matches():")
import re

text = "Madara once said wake up to reality"
word = "Madara"

print(re.match(word, text))
print()


# Comparing strings.
print("Comparing strings:")
a = "Itachi uchiha"
b = "Madara uchiha"
c = a

print(a == b)
print(a == c)
print(b == c)
print(a != b)
print()


# startsWith(), endsWith().
print("startsWith(), endsWith():")
s = "Minato Namikaze"

print(s.startswith("Minato"))
print(s.endswith("kaze"))
print()


# Trimming strings with strip().
print("Trimming strings with strip():")
s3 = "Hello World hi"

print(s3.strip("hi"))
print()


# Replacing characters in strings with replace()
print("Replacing characters in strings with replace():")
s4 = "Hi World"

print(s4.replace("Hi", "Hello"))
print()


# Splitting strings with split()
print("Splitting strings with split():")
s5 = "hi-hello-bye"

print(s5.split("-"))
print()


# Converting integer objects to Strings.
print("Converting integer objects to Strings:")
num = 10
num_str = str(num)

print(num_str)
print(type(num_str))
print()


# Converting to uppercase and lowercase.
print("Converting to uppercase and lowercase:")
s6 = "hello"
s7 = "WORLD"

print(s6.upper())
print(s7.lower())



#outputs:
# Different ways creating a string:
# Hello
# Using single quotes to create a string: Hello
# Hello
# Using double quotes to create a string: Hello
# World
# Using triple quotes to create a string: World
# Welcome to
# the world of Python

# Concatenating two strings using + operator:
# Concatenated two different strings: HelloWorld

# Finding the length of the string:
# length of the string: 10

# Searching in strings using index():
# Position of ish: 4
# Position of h: 3

# Matching a String Against a Regular Expression With matches():
# <re.Match object; span=(0, 6), match='Madara'>

# Comparing strings:
# False
# True
# False
# True

# startsWith(), endsWith():
# True
# True

# Trimming strings with strip():
# Hello World

# Replacing characters in strings with replace():
# Hello World

# Splitting strings with split():
# ['hi', 'hello', 'bye']

# Converting integer objects to Strings:
# 10
# <class 'str'>

# Converting to uppercase and lowercase:
# HELLO
# world