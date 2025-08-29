int add(String numbers) {
  if (numbers.isEmpty) return 0;
  return 0;
}

void main() {
  print("Test Case for '': ${add('')}"); // Should print 0

  print("Test Case for '1': ${add('1')}"); // Should print 1
  print("Test Case for '1,2': ${add('1,2')}"); // Should print 3
}
