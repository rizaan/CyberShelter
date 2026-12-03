
# Program 3: Word Frequency Counter

# Get a sentence from the user
sentence = input("Enter a sentence: ")

# Convert sentence to lowercase and split into words
words = sentence.lower().split()

# Create an empty dictionary
word_count = {}

# Count the frequency of each word
for word in words:
    if word in word_count:
        word_count[word] += 1
    else:
        word_count[word] = 1

# Display word frequencies
if not word_count:
    print("No words entered.")
else:
    print("Word frequencies:")

    for word, count in word_count.items():
        print(f"{word}: {count}")
