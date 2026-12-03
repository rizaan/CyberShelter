
# Program 1: Prime Number Checker

# Function to check whether a number is prime
def is_prime(number):
    # Numbers less than 2 are not prime
    if number < 2:
        return False

    # Check divisibility from 2 up to square root of number
    for i in range(2, int(number ** 0.5) + 1):
        if number % i == 0:
            return False

    return True


# Take input from the user
try:
    num = int(input("Enter a number: "))

    if is_prime(num):
        print(f"{num} is a prime number.")
    else:
        print(f"{num} is not a prime number.")

except ValueError:
    print("Invalid input! Please enter an integer.")
