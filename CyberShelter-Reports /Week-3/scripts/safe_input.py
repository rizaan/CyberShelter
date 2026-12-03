
# Program 5: Exception Handling

try:
    # Take two numbers from the user
    num1 = input("Enter the first number: ")
    num2 = input("Enter the second number: ")

    # Check for empty input
    if not num1.strip() or not num2.strip():
        raise ValueError("Input cannot be empty.")

    # Convert inputs into floating-point numbers
    a = float(num1)
    b = float(num2)

    # Calculate the sum
    result = a + b

    print(f"Sum = {result}")

except ValueError as error:
    # Handle invalid or empty input
    print(f"Error: {error}")

finally:
    # This block always executes
    print("Program execution completed.")
