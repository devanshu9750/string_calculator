int add(String numbers) {
  if (numbers.isEmpty) return 0;

  int sum = numbers.split(',').map(int.parse).reduce((a, b) => a + b);

  return sum;
}

void main() {
  print("Test Case for '': ${add('')}"); // Should print 0

  print("Test Case for '1': ${add('1')}"); // Should print 1
  print("Test Case for '1,2': ${add('1,2')}"); // Should print 3
}
