def bubble_sort(arr):
    for end in range(len(arr) - 1, 0, -1):
        swapped = False
        for index in range(end):
            if arr[index] > arr[index + 1]:
                arr[index], arr[index + 1] = arr[index + 1], arr[index]
                swapped = True
        if not swapped:
            break

#! Test cases (Don't edit):
arr = [64, 25, 12, 22, 11]
print("Original array:", arr)

bubble_sort(arr)
print("Sorted array:", arr)
