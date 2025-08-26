# This is sample Python code with some issues for SonarLint to detect

def greet(name):
    print("Hello, " + name)
    unused_variable = 123  # SonarLint will highlight this as unused

def calculate_area(length, width):
    if length == length:  # Redundant condition
        return length * width

class Person:
    def __init__(self, name, age):
        self.name = name
        self.age = age
        # No validation or docstring here

    def is_adult(self):
        if self.age >= 18:
            return True
        else:
            return False

greet("Rakshitha")
area = calculate_area(5, 3)
print("Area:", area)

p = Person("John", 17)
print("Is adult?", p.is_adult())
