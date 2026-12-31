# Python - Easy

# TODO: Create a Simple Python Program that:
# lists the first 10 natural numbers,
# prints that list to the console and,
# prints the sum of the numbers of that list

def function(numbers):
    return sum(numbers)

if __name__ == "__main__":
    natural_numbers = list(range(1, 11))
    print("First 10 natural numbers:", natural_numbers)
    print("Sum:", function(natural_numbers))