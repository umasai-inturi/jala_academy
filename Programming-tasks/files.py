# Write a program to read text file.

# open file in read mode
f1 = open("HW.txt", "r")
content = f1.read()
print(content)
f1.close()

print()

# create/write into another file
f2 = open("Blank.txt", "w")
text = "Python"
f2.write(text)
f2.close()

print()

# open file in read and write mode
f3 = open("HW.txt", "r+")
line = f3.readline(11)
print(line)
f3.close()

print()