int add(String numbers) {
  if (numbers.isEmpty) return 0;

  String customDelimiter = '';
  if (numbers.startsWith('//')) {
    customDelimiter = numbers[2];
    numbers = numbers.substring(4);
  }

  final regex = RegExp('[,\n$customDelimiter]');
  List<int> parsedNumbers = numbers.split(regex).map(int.parse).toList();

  if (parsedNumbers.any((num) => num < 0)) {
    throw Exception("negative numbers not allowed ${parsedNumbers.where((num) => num < 0).join(', ')}");
  }

  int sum = parsedNumbers.reduce((a, b) => a + b);

  return sum;
}

void main() {
  print("Test Case for '': ${add('')}"); // Should print 0

  print("Test Case for '1': ${add('1')}"); // Should print 1
  print("Test Case for '1,2': ${add('1,2')}"); // Should print 3

  print("Test Case for '1,2,3,2,23,4,2,3,23': ${add('1,2,3,2,23,4,2,3,23')}"); // Should print 63
  print("Test Case for '10,20,30,40,50,60,70,80,90,100': ${add('10,20,30,40,50,60,70,80,90,100')}"); // Should print 550

  print("Test Case for '1\\n2,3': ${add('1\n2,3')}"); // Should print 6
  print("Test Case for '1\\n2\\n9': ${add('1\n2\n9')}"); // Should print 12

  print("Test Case for '//;\\n1;2': ${add('//;\n1;2')}"); // Should print 3
  print("Test Case for '//;\\n1;2,5': ${add('//;\n1;2,5')}"); // Should print 8

  try {
    print("Test Case for '-1,-2,1,3,2,342,3': ${add('-1,-2,1,3,2,342,3')}"); // Should throw an exception
  } catch (error) {
    print(error);
  }

  try {
    print("Test Case for '-11\n-2,11,3,2,342,3': ${add('-11\n-2,11,3,2,342,3')}"); // Should throw an exception
  } catch (error) {
    print(error);
  }
}
