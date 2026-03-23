#Creating dictionary
print("Dictionary in Python")
Dict = {}
Dict[1] = "Kashish"
Dict[2] = "Kritika"
Dict[3] = "Aastha"
Dict[4] = "Vaishali"
Dict[5] = "Muskan"

print("Dictionary with each item as a pair:", Dict)


#adding element in dictionary
print("Adding element in Dictionary:")
Dict[6] = "Nitya"
print("\n Dictionary with new item added:", Dict)


#updating values in dictionary
print("Updating values in Dictionary:")
Dict[3] = "Navdisha"
print("\n Dictionary with updated values:", Dict)


#accessing one value
print("Accessing one value in Dictionary:")
value = Dict[1]
print("\n Accessing one value in Dictionary:", value)


#deleting value from drictionary
print("Deleting value from Dictionary:")
Dict.pop(6)
print("\n Delete a value from a Dictionary:", Dict)


#creating a nested dictionary
print("Creating a Nested Dictionary:")
Dict1 = {}
Dict1[1] = "Kashish"
Dict1[2] = "Kritika"
Dict1[3] = {"Age": 18, "Branch": "CSE", "Year": "Third Year"}

print("\n Nested loop Dictionary:", Dict1)


print("\n Accessing an element of a Nested Dictionary:", Dict1[2])


# output:
# Dictionary in Python
# Dictionary with each item as a pair: {1: 'Kashish', 2: 'Kritika', 3: 'Aastha', 4: 'Vaishali', 5: 'Muskan'}
# Adding element in Dictionary:

#  Dictionary with new item added: {1: 'Kashish', 2: 'Kritika', 3: 'Aastha', 4: 'Vaishali', 5: 'Muskan', 6: 'Nitya'}
# Updating values in Dictionary:

#  Dictionary with updated values: {1: 'Kashish', 2: 'Kritika', 3: 'Navdisha', 4: 'Vaishali', 5: 'Muskan', 6: 'Nitya'}
# Accessing one value in Dictionary:

#  Accessing one value in Dictionary: Kashish
# Deleting value from Dictionary:

#  Delete a value from a Dictionary: {1: 'Kashish', 2: 'Kritika', 3: 'Navdisha', 4: 'Vaishali', 5: 'Muskan'}
# Creating a Nested Dictionary:

#  Nested loop Dictionary: {1: 'Kashish', 2: 'Kritika', 3: {'Age': 18, 'Branch': 'CSE', 'Year': 'Third Year'}}

#  Accessing an element of a Nested Dictionary: Kritika