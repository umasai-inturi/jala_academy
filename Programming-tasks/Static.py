# Define a static variable and access that through a class.
print("Static variable example:")
class Python:
    staticVariable = 9   # static (class) variable


# Access through class
print("Accessing static variable through class:")
print(Python.staticVariable)


# Change using class name
print("Changing static variable using class name:")
Python.staticVariable = 12
print(Python.staticVariable)


# Access through object
print("Accessing static variable through object:")
obj = Python()
print(obj.staticVariable)


# Change using object
print("Changing static variable using object:")
obj.staticVariable = 15
print(obj.staticVariable)

# Class variable value remains same
print("Class variable value remains same:")
print(Python.staticVariable)


#outputs
#Static variable example:
# Accessing static variable through class:
# 9
# Changing static variable using class name:
# 12
# Accessing static variable through object:
# 12
# Changing static variable using object:
# 15
# Class variable value remains same:
# 12