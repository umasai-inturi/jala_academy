# Write a function to add integer values of an array.
print("Sum of integer values in an array:")
arr = [10, 20, 30, 40]
total = 0

for i in arr:
    total = total + i

print("Sum of all integer values in array:", total)


# Write a function to calculate the average value of an array of integers.
print("Average value of an array of integers:")

def cal_average(nums):
    s = 0
    for n in nums:
        s = s + n
    avg = s / len(nums)
    return avg

print("The average is", cal_average([10, 21, 32, 43, 54]))


# Write a program to find the index of an array element.
print("Index of an array element:")
arr = [1,3,5,3,1,2,6,5,3,8,6,9]

print("Index of 3:", arr.index(3))
print("Index of 9:", arr.index(9))
print("Index of 8:", arr.index(8))


# Write a function to test if array contains a specific value.
print("Test if array contains a specific value:")

arr = [4,5,45,40,50]

if 5 in arr:
    print("Element exist")


# Write a function to remove a specific element from an array.
print("Remove a specific element from an array:")

arr = [44,55,0,15,19,5,4]

arr.remove(0)
print(arr)


# Write a function to copy an array to another array
print("Copy an array to another array:")

arr = ['k','a','s','h','i']

arr1 = arr[:]   # copying array
print(arr1)


# Write a function to insert an element at a specific position in the array.
print("Insert an element at a specific position in the array:")

arr = [101,303,404,505,606,707,808,909]

arr.insert(1, 202)
print(arr)


# Write a function to find the minimum and maximum value of an array.
print("Minimum and Maximum value of an array:")

arr = [100,3,3000,20,500,9999,10000,10003]

print("Minimum value:", min(arr))
print("Maximum value:", max(arr))


# Write a function to reverse an array of integer values.
print("Reverse an array of integer values:")
arr = [9,8,7,6,5]

arr = arr[::-1]
print(arr)


# Write a function to find the duplicate values of an array.
print("Duplicate values of an array:")

arr = [21,11,31,13,11]

for i in range(len(arr)):
    for j in range(i+1, len(arr)):
        if arr[i] == arr[j]:
            print("Duplicate element:", arr[i])


# Write a program to find the common values between two arrays.
print("Common values between two arrays:")

arr = ['k','a','s','h','i']
arr1 = ['s','h','g']

common = []

for i in arr:
    if i in arr1:
        common.append(i)

print("Common values in given arrays:", common)


# Write a method to remove duplicate elements from an array.
print("Remove duplicate elements from an array:")
arr = [11,22,33,11,44,55]

new_arr = []

for i in arr:
    if i not in new_arr:
        new_arr.append(i)

print(new_arr)


# Write a method to find the second largest number in an array.
print("Second largest number in an array:")

arr = [101,404,202,909,606,505,808,303,707]

arr.sort()

print("Second largest number:", arr[-2])


# Write a method to find number of even number and odd numbers in an array.
print("Number of even number and odd numbers in an array:")

arr = [1,2,3,4,5,6,7,8,9]

even = 0
odd = 0

for i in arr:
    if i % 2 == 0:
        even = even + 1
    else:
        odd = odd + 1

print("Even Numbers in given array:", even)
print("Odd Numbers in given array:", odd)


# Write a function to get the difference of largest and smallest value.
print("Difference of largest and smallest value in an array:")
arr = [10,6,11,13,14]

difference = max(arr) - min(arr)

print("Diffrence of largest and smallest value:", difference)


# Write a method to verify if the array contains two specified elements(12,23).
print("Verify if the array contains two specified elements(12,23):")

arr = [1,12,19,23,33,54]

if 12 in arr:
    print("Exist in array")

if 23 in arr:
    print("Exist in array")



# output: 

#    Sum of integer values in an array:
# Sum of all integer values in array: 100
# Average value of an array of integers:
# The average is 32.0
# Index of an array element:
# Index of 3: 1
# Index of 9: 11
# Index of 8: 9
# Test if array contains a specific value:
# Element exist
# Remove a specific element from an array:
# [44, 55, 15, 19, 5, 4]
# Copy an array to another array:
# ['k', 'a', 's', 'h', 'i']
# Insert an element at a specific position in the array:
# [101, 202, 303, 404, 505, 606, 707, 808, 909]
# Minimum and Maximum value of an array:
# Minimum value: 3
# Maximum value: 10003
# Reverse an array of integer values:
# [5, 6, 7, 8, 9]
# Duplicate values of an array:
# Duplicate element: 11
# Common values between two arrays:
# Common values in given arrays: ['s', 'h']
# Remove duplicate elements from an array:
# [11, 22, 33, 44, 55]
# Second largest number in an array:
# Second largest number: 808
# Number of even number and odd numbers in an array:
# Even Numbers in given array: 4
# Odd Numbers in given array: 5
# Difference of largest and smallest value in an array:
# Diffrence of largest and smallest value: 8
# Verify if the array contains two specified elements(12,23):
# Exist in array
# Exist in array