print("Exceptions in Python")
a = [1, 2, 3]

try:
    print("Second element =", a[1])

    # trying to access element that is not present
    print("Fourth element =", a[5])
    value = a[5]
    print("Fourth element =", value)

except Exception:
    print("An error occurred while accessing list")

print()


b = [3, 2, 1]

try:
    result = (a == b)
except:
    print("Comparison error")
else:
    if result:
        print("Both Equal")
    else:
        print("They are not equal")

print()


try:
    num = 10
    ans = num / 0
    print(ans)

except ZeroDivisionError:
    print("Division by zero is not allowed")

finally:
    print("Finally block executed")

   # output:
#     Exceptions in Python
# Second element = 2
# An error occurred while accessing list

# They are not equal

# Division by zero is not allowed
# Finally block executed