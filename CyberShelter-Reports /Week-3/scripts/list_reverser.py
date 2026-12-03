
# Program 2: Reverse a List

# Original list
numbers = [10, 20, 30, 40, 50]

# Create an empty list for reversed elements
reversed_list = []

# Loop through the original list from the last index
for i in range(len(numbers) - 1, -1, -1):
    reversed_list.append(numbers[i])

# Display results
print("Original list:", numbers)
print("Reversed list:", reversed_list)
