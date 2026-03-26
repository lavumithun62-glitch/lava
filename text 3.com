Mini Project 1: Employee Management System

Concepts: Dictionary, List, Functions
👉 Build a system to manage employees.
Requirements:
Store multiple employees (list of dictionaries)
Each employee: name, age, role, salary
Add new employee
Update employee details
Delete employee
Display all employees


employees = []

# Add Employee

def add_employee():
    name = input("Enter name: ")
    age = int(input("Enter age: "))
    role = input("Enter role: ")
    salary = float(input("Enter salary: "))
    
 emp = {
        "name": name,
        "age": age,
        "role": role,
        "salary": salary
    }
employees.append(emp)
    print("Employee added successfully!\n")

# Display Employees

def display_employees():
    if not employees:
        print("No employees found.\n")
        return

         print("\nEmployee List:")
    for i, emp in enumerate(employees):
        print(f"{i+1}. Name: {emp['name']}, Age: {emp['age']}, Role: {emp['role']}, Salary: {emp['salary']}")
    print()

 Update Employee

def update_employee():
    display_employees()
    
    if not employees:
        return

    index = int(input("Enter employee number to update: ")) - 1
    
    if 0 <= index < len(employees):
        print("Enter new details:")
        employees[index]["name"] = input("Enter name: ")
        employees[index]["age"] = int(input("Enter age: "))
        employees[index]["role"] = input("Enter role: ")
        employees[index]["salary"] = float(input("Enter salary: "))

        print("Employee updated successfully!\n")
    else:
        print("Invalid selection!\n")


# Delete Employee

def delete_employee():
    display_employees()
    if not employees:
        return
    
    index = int(input("Enter employee number to delete: ")) - 1
    
    if 0 <= index < len(employees):
        removed = employees.pop(index)
        print(f"Employee {removed['name']} deleted successfully!\n")
    else:
        print("Invalid selection!\n")


# Menu

def menu():
    while True:
        print("=== Employee Management System ===")
        print("1. Add Employee")
        print("2. Display Employees")
        print("3. Update Employee")
        print("4. Delete Employee")
        print("5. Exit")
        
        choice = input("Enter your choice: ")
        
        if choice == "1":
            add_employee()
        elif choice == "2":
            display_employees()
        elif choice == "3":
            update_employee()
        elif choice == "4":
            delete_employee()
        elif choice == "5":
            print("Exiting program...")
            break
        else:
            print("Invalid choice! Try again.\n")


menu()





Mini Project 2: Student Report Card
Concepts: Dictionary, Functions, Formatting
👉 Create a report system.
Requirements:
Store student name and marks (3 subjects)
Calculate total and average
Print formatted report card
Display grade based on average



# Student Report Card System

# Function to calculate grade

def calculate_grade(avg):
    if avg >= 90:
        return "A+"
    elif avg >= 75:
        return "A"
    elif avg >= 60:
        return "B"
    elif avg >= 50:
        return "C"
    else:
        return "Fail"


# Function to create report card

def create_report():
    name = input("Enter student name: ")
    
    marks = {}
subjects = ["Math", "Science", "English"]
    
    for sub in subjects:
        marks[sub] = float(input(f"Enter marks for {sub}: "))
    
    total = sum(marks.values())
    average = total / len(subjects)
    grade = calculate_grade(average)
    
    print_report(name, marks, total, average, grade)

Function to print formatted report

def print_report(name, marks, total, average, grade):
    print("\n" + "="*30)
    print("      REPORT CARD")
    print("="*30)
    print(f"Name    : {name}")
    
    print("\nMarks:")
    for subject, score in marks.items():
        print(f"{subject:<10} : {score:>6}")
    
    print("-"*30)
    print(f"{'Total':<10} : {total:>6}")
    print(f"{'Average':<10} : {average:>6.2f}")
    print(f"{'Grade':<10} : {grade:>6}")
    print("="*30)


create_report()




 Mini Project 3: Shopping Cart System
Concepts: List, Dictionary, Loop
👉 Simulate an online cart.
Requirements:
Add products (name, price, quantity)
Calculate total bill
Remove item from cart
Display all items in formatted way


# Shopping Cart System

cart = []

# Add product

def add_product():
    name = input("Enter product name: ")
    price = float(input("Enter price: "))
    quantity = int(input("Enter quantity: "))
item = {
        "name": name,
        "price": price,
        "quantity": quantity
    }
    
    cart.append(item)
    print("Product added to cart!\n")


# Display cart

def display_cart():
    if not cart:
        print("Cart is empty.\n")
        return
    
    print("\nYour Cart:")
    print("-" * 40)
    print(f"{'Name':<10} {'Price':<10} {'Qty':<5} {'Total':<10}")
    print("-" * 40)
    
    total_bill = 0
    
    for item in cart:
        total = item["price"] * item["quantity"]
        total_bill += total
        
        print(f"{item['name']:<10} {item['price']:<10} {item['quantity']:<5} {total:<10}")
    
    print("-" * 40)
    print(f"{'Total Bill':<25} {total_bill}")
    print("-" * 40 + "\n")


# Remove product

def remove_product():
    display_cart()
    
    if not cart:
        return
    
    name = input("Enter product name to remove: ")
    
    for item in cart:
        if item["name"].lower() == name.lower():
            cart.remove(item)
            print("Product removed!\n")
            return
    
    print("Product not found!\n")


# Menu

def menu():
    while True:
        print("=== Shopping Cart ===")
        print("1. Add Product")
        print("2. View Cart")
        print("3. Remove Product")
        print("4. Exit")
        
        choice = input("Enter choice: ")
        
        if choice == "1":
            add_product()
        elif choice == "2":
            display_cart()
        elif choice == "3":
            remove_product()
        elif choice == "4":
            print("Thank you for shopping!")
            break
        else:
            print("Invalid choice!\n")


# Run program
menu()




Mini Project 4: Login & User Validation
Concepts: Dictionary, Condition
👉 Basic authentication system.
Requirements:
Store users (username & password)
Take login input
Validate credentials
Print success or failure message


# Login & User Validation System

# Stored users (username: password)
users = {
    "admin": "1234",
    "john": "pass123",
    "alice": "alice@2024"
}

# Login function
def login():
    username = input("Enter username: ")
    password = input("Enter password: ")
    
    # Validate credentials
 if username in users:
        if users[username] == password:
            print("Login successful! ✅\n")
        else:
            print("Incorrect password \n")
    else:
        print("Username not found \n")

login()




Mini Project 5: Unique Visitor Counter
Concepts: Set
👉 Track unique visitors.
Requirements:
Store visitor names in a set
Avoid duplicates
Print total unique visitors

# Unique Visitor Counter

visitors = set()

def add_visitor():
    name = input("Enter visitor name: ")
    
    if name in visitors:
        print("Visitor already recorded!\n")
    else:
        visitors.add(name)
        print("Visitor added successfully!\n")


def display_visitors():
    if not visitors:
        print("No visitors yet.\n")
        return
    
    print("\nUnique Visitors:")
    for v in visitors:
        print("-", v)
    
    print(f"\nTotal Unique Visitors: {len(visitors)}\n")


# Menu
def menu():
    while True:
        print("=== Visitor Counter ===")
        print("1. Add Visitor")
        print("2. Show Visitors")
        print("3. Exit")
        
        choice = input("Enter choice: ")
        
        if choice == "1":
            add_visitor()
        elif choice == "2":
            display_visitors()
        elif choice == "3":
            print("Exiting program...")
            break
        else:
            print("Invalid choice!\n")


menu()





Mini Project 6: String Formatter Tool
Concepts: String Formatting
👉 Build a formatting utility.
Requirements:
Input name and product
Display formatted sentence
Show padded output (left, right, center)



# String Formatter Tool

def format_text():
    name = input("Enter your name: ")
    product = input("Enter product name: ")

# Formatted sentence
    sentence = f"{name} purchased a {product}."
    
    print("\nFormatted Sentence:")
    print(sentence)

print("\n--- Text Alignment ---")

# Padding examples
    print("\nLeft Aligned:")
    print(f"{sentence:<40}")

print("\nRight Aligned:")
    print(f"{sentence:>40}")
    
    print("\nCenter Aligned:")
    print(f"{sentence:^40}")
    
format_text()





Mini Project 7: Bank Account System
Concepts: Functions, Dictionary
👉 Simulate bank operations.
Requirements:
Create account (name, balance)
Deposit money
Withdraw money
Check balance


# Bank Account System

account = {}

# Create account
def create_account():
    name = input("Enter account holder name: ")
    balance = float(input("Enter initial balance: "))
    
    account["name"] = name
    account["balance"] = balance
    
    print("Account created successfully!\n")


# Deposit money

def deposit():
    if not account:
        print("Create an account first!\n")
        return
    
    amount = float(input("Enter amount to deposit: "))
    
    if amount > 0:
        account["balance"] += amount
        print("Amount deposited successfully!\n")
    else:
        print("Invalid amount!\n")


# Withdraw money

def withdraw():
    if not account:
        print("Create an account first!\n")
        return
    
    amount = float(input("Enter amount to withdraw: "))
    
    if amount <= account["balance"]:
        account["balance"] -= amount
        print("Withdrawal successful!\n")
    else:
        print("Insufficient balance!\n")


# Check balance

def check_balance():
    if not account:
        print("Create an account first!\n")
        return
    
    print(f"\nAccount Holder: {account['name']}")
    print(f"Current Balance: {account['balance']}\n")


# Menu

def menu():
    while True:
        print("=== Bank Account System ===")
        print("1. Create Account")
        print("2. Deposit")
        print("3. Withdraw")
        print("4. Check Balance")
        print("5. Exit")
        
        choice = input("Enter choice: ")
        
        if choice == "1":
            create_account()
        elif choice == "2":
            deposit()
        elif choice == "3":
            withdraw()
        elif choice == "4":
            check_balance()
        elif choice == "5":
            print("Thank you for using the bank system!")
            break
        else:
            print("Invalid choice!\n")

menu()





Mini Project 8: Voting System
Concepts: Dictionary, Loop
👉 Count votes for candidates.
Requirements:
Store candidates and votes
Add vote
Display winner


# Voting System

votes = {
    "Alice": 0,
    "Bob": 0,
    "Charlie": 0
}

# Add vote

def add_vote():
    print("\nCandidates:", ", ".join(votes.keys()))
    choice = input("Enter candidate name: ")
    
if choice in votes:
        votes[choice] += 1
        print("Vote added successfully!\n")
else:
        print("Invalid candidate!\n")

# Display results

def display_results():
    print("\nVoting Results:")
    for candidate, count in votes.items():
        print(f"{candidate}: {count} votes")
    print()

# Find winner

def find_winner():
    winner = max(votes, key=votes.get)
    print(f"\nWinner is {winner} with {votes[winner]} votes!\n")


# Menu

def menu():
    while True:
        print("=== Voting System ===")
        print("1. Add Vote")
        print("2. Show Results")
        print("3. Show Winner")
        print("4. Exit")
        choice = input("Enter choice: ")
        
        if choice == "1":
            add_vote()
        elif choice == "2":
            display_results()
        elif choice == "3":
            find_winner()
        elif choice == "4":
            print("Exiting voting system...")
   break
        else:
            print("Invalid choice!\n")


# Run program
menu()





🔥 Mini Project 9: Course Enrollment System
Concepts: List + Dictionary
👉 Manage student enrollments.

Requirements:
Add student with course list
Update courses
Display student details


# Course Enrollment System

students = []

# Add student

def add_student():
    name = input("Enter student name: ")
    courses = input("Enter courses (comma separated): ").split(",")
    

 # Remove extra spaces
    courses = [c.strip() for c in courses]
    
 student = {
        "name": name,
        "courses": courses
    }

 students.append(student)
    print("Student added successfully!\n")

# Display students
def display_students():
    if not students:
        print("No students found.\n")
        return
    
    print("\nStudent Details:")
    for i, student in enumerate(students):
        print(f"{i+1}. Name: {student['name']}")
        print("   Courses:", ", ".join(student["courses"]))
    print()


# Update courses
def update_courses():
    display_students()
    
    if not students:
        return
    
    index = int(input("Enter student number to update: ")) - 1
    
    if 0 <= index < len(students):
        new_courses = input("Enter new courses (comma separated): ").split(",")
        students[index]["courses"] = [c.strip() for c in new_courses]
        
        print("Courses updated successfully!\n")
    else:
        print("Invalid selection!\n")


# Menu
def menu():
    while True:
        print("=== Course Enrollment System ===")
        print("1. Add Student")
        print("2. View Students")
        print("3. Update Courses")
        print("4. Exit")
        
        choice = input("Enter choice: ")
        
        if choice == "1":
            add_student()
        elif choice == "2":
            display_students()
        elif choice == "3":
            update_courses()
        elif choice == "4":
            print("Exiting system...")
            break
        else:
            print("Invalid choice!\n")


menu()




🔥 Mini Project 10: Number Utility Tool
Concepts: Functions, Formatting
👉 Work with numbers.
Requirements:
Convert number to binary, octal, hex
Format large numbers with commas
Print scientific notation


# Number Utility Tool

# Conversion function

def convert_number(num):
    print("\n--- Number Conversions ---")
    print(f"Binary      : {bin(num)}")
    print(f"Octal       : {oct(num)}")
    print(f"Hexadecimal : {hex(num)}")

# Formatting function

def format_number(num):
    print("\n--- Number Formatting ---")
    
# Comma formatting

    print(f"With commas        : {num:,}")
    
    # Scientific notation
    print(f"Scientific notation: {num:.2e}")

Main function

def number_tool():
    num = int(input("Enter a number: "))
    
    convert_number(num)
    format_number(num)


# Run program

number_tool()











