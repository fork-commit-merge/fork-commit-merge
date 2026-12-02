# Python - Easy

# Create a simple Python program that:
# lists the first 10 natural numbers,
# prints that list to the console and,
# prints the sum of the numbers of that list


def function(numbers):
    """Print the list of numbers and the sum of its items."""
    print(numbers)
    print(sum(numbers))


# The first 10 natural numbers: 1 through 10
natural_numbers = list(range(1, 11))

function(natural_numbers)
