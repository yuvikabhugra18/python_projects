import string
import random

def generate_password(length):
    if length < 4:
        return "Password length should be at least 4"

    lower = string.ascii_lowercase
    upper = string.ascii_uppercase
    digits = string.digits
    symbols = "!@#$%^&*()_+-=[]{}|;:,.<>?/"

    # ensure at least one from each category
    password = [
        random.choice(lower),
        random.choice(upper),
        random.choice(digits),
        random.choice(symbols)
    ]

    all_chars = lower + upper + digits + symbols

    for _ in range(length - 4):
        password.append(random.choice(all_chars))

    random.shuffle(password)
    return "".join(password)


while True:
    print("\n--- Password Generator ---")
    print("1. Generate Password")
    print("2. Exit")

    choice = input("Enter choice: ")

    if choice == "2":
        print("Goodbye!")
        break

    if choice == "1":
        try:
            length = int(input("Enter password length: "))
            print("Generated Password:", generate_password(length))
        except ValueError:
            print("Please enter a valid number.")
    else:
        print("Invalid choice.")
