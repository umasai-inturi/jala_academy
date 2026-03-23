
print("Abstract class example")
from abc import ABC, abstractmethod

# base class / super class
print("Base class")
class Polygon(ABC):

    @abstractmethod
    def sides(self):
        pass


# subclass
print("Subclass")
class Triangle(Polygon):

    def sides(self):
        print("Triangle has 3 sides")


class Pentagon(Polygon):

    def sides(self):
        print("Pentagon has 5 sides")


class Hexagon(Polygon):

    def sides(self):
        print("Hexagon has 6 sides")


class Quadrilateral(Polygon):

    def sides(self):
        print("Quadrilateral has 4 sides")


# Driver code
print("Driver code")
t = Triangle()
t.sides()

q = Quadrilateral()
q.sides()

p = Pentagon()
p.sides()

h = Hexagon()
h.sides()



# output:
# Abstract class example
# Base class
# Subclass
# Driver code
# Triangle has 3 sides
# Quadrilateral has 4 sides
# Pentagon has 5 sides
# Hexagon has 6 sides