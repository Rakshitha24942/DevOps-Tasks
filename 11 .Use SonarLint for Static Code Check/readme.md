# Task 11: Use SonarLint for Static Code Checks

## Objective
To use SonarLint in Visual Studio Code to perform static code analysis on a Python project and detect issues before deployment.

## Tools Used
- Visual Studio Code
- SonarLint extension
- Python

## Steps Performed
1. Installed **SonarLint** extension in VS Code.
2. Created a new Python file `app.py` with some intentional issues:
   - Unused variables
   - Redundant conditions
   - Missing docstrings
3. Opened the file in VS Code and verified that **SonarLint automatically detected code issues**.
4. Reviewed the suggestions from SonarLint to improve code quality.

## Sample Code Used (app.py)
```python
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
        self.age = age  # No validation or docstring here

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
```

## Outcome
SonarLint successfully detected several issues in the code and provided real-time suggestions in VS Code. This helps improve code quality before it reaches production.

