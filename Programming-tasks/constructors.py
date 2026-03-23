class A:
    # default constructor
    print("Constructor in Python")
    def __init__(self):
        self.name = "Kashish"

    # method to print data member
    def print_A(self):
        print(self.name)


# creating object of class A
print("Constructor in Python")  
obj = A()
obj.print_A()


class B(A):
    def __init__(self):
        self.name = "KG"

    def print_B(self):
        print(self.name)


# creating object of class B
print("Constructor in object of class B")
obj1 = B()
obj1.print_B()


class C:
    # public data member
    print("public data member")
    name = None

    # protected data member
    print("protected data member")
    _roll = None

    # private data member
    print("private data member")
    __branch = None

    # constructor
    print("Constructor in Python")
    def __init__(self, name, roll, branch):
        self.name = name
        self._roll = roll
        self.__branch = branch

    def dsiplayName(self):
        print("Name:", self.name)

    # protected member function
    print("Protected member function")
    def _displayRoll(self):
        print("Roll:", self._roll)

    # private member function
    print("Private member function")
    def __displayBranch(self):
        print("Branch:", self.__branch)

    # public function to access private function
    print("Public function to access private function")
    def access__displayBranch(self):
        self.__displayBranch()


class D(C):
    def __init__(self, name, roll, branch):
        super().__init__(name, roll, branch)

    # function to access protected method
    print("Function to access protected method")
    def access_displayRoll(self):
        self._displayRoll()


# creating object of derived class
print("Creating object of derived class")
obj2 = D("Kashish", 5, "CSE")

# calling functions
print("Calling functions")
obj2.dsiplayName()
obj2.access_displayRoll()
obj2.access__displayBranch()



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