void main() {
  // List<int> data = [5, 10, 15, 20, 25];
  // double mean = calculateMean(data);
  // print('Mean: $mean');  // Expected output: Mean: 15.0
}

// Returns the mean of a list of integers as a double.
// Sums the values with a loop instead of using built-in Dart helpers.
double calculateMean(List<int> numbers) {
  int sum = 0;
  for (final number in numbers) {
    sum += number;
  }
  return sum / numbers.length;
}

