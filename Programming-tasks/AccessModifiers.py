# super class
print("Super class")
class Super:
    
    # public data member
    print("public data member")
    var1 = None

    # protected data member
    print("protected data member")
    _var2 = None

    # private data member
    print("private data member")
    __var3 = None

    # constructor
    print("Constructor in Python")
    def __init__(self, v1, v2, v3):
        self.var1 = v1
        self._var2 = v2
        self.__var3 = v3

    # public member function
    print("Public member function")
    def showPublic(self):
        print("Public Data Member:", self.var1)

    # protected member function
    print("Protected member function")
    def _showProtected(self):
        print("Protected Data Member:", self._var2)

    # private member function
    print("Private member function")    
    def __showPrivate(self):
        print("Private Data Member:", self.__var3)

    # public method to access private
    print("Public function to access private function")
    def getPrivate(self):
        self.__showPrivate()


# derived class
print("Derived class")
class Sub(Super):

    # constructor
    print("Constructor in derived class")
    def __init__(self, v1, v2, v3):
        super().__init__(v1, v2, v3)

    # public method
    print("Public method to access protected method")
    def getProtected(self):
        self._showProtected()


# creating object of subclass
print("Creating object of subclass")
obj = Sub("KG", 5, "KG !")

# calling public methods
print("Calling public methods")
obj.showPublic()
obj.getProtected()
obj.getPrivate()

# accessing protected variable using object
print("objects is accessing protected member")
print("Object is accessing protected member:", obj._var2)

# cannot access private variable directly
# print(obj.__var3)





# Super class
# public data member
# protected data member
# private data member
# Constructor in Python
# Public member function
# Protected member function
# Private member function
# Public function to access private function
# Derived class
# Constructor in derived class
# Public method to access protected method
# Creating object of subclass
# Calling public methods
# Public Data Member: KG
# Protected Data Member: 5
# Private Data Member: KG !
# objects is accessing protected member
# Object is accessing protected member: 5