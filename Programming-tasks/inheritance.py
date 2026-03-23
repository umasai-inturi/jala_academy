print("Inheritance in Python")
class A():  
    def display(self):
        print("Display Inside class A")
    
    # class A show method    
    print("Show Inside class A")
    def show(self):
        print("Show Inside class A")
    

# Inherited or Sub class (Note A in bracket) 
print("Inheritance in Python")
class B(A): 
    def print(self):
        print("Print Inside class B")
    
    # class B show method
    print("Show Inside class B")
    def show(self):
        print("Show Inside class B")
    

# Inherited or Sub class (Note B in bracket) 
print("Inheritance in Python")
class C(B): 
          
    # class C show method
    print("Show Inside class C")
    def show(self):
        print("Show Inside class C")
    

# Driver code 
print("Inheritance in Python")
s = A()
s.display()

k = B()
k.print()

g = C()   
g.show()


# output:
# Display Inside class A
# Print Inside class B
# Show Inside class C