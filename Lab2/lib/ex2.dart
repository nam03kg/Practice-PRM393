void main() {
  print('===================================================');
  print('🚀 LAB 2 - EXERCISE 2: COLLECTIONS & OPERATORS');
  print('===================================================\n');

  List<int> numbers = [10, 20, 30, 40, 50];

  int firstElement = numbers[0];
  int lastElement = numbers[4];

  int sum = firstElement + lastElement;
  int difference = lastElement - firstElement;
  bool isEqual = (firstElement == lastElement);
  bool isLogicTrue = (sum > 50 && difference < 100);

  print('List initial: $numbers');
  print('Sum of first and last: $sum');
  print('Difference: $difference');
  print('Are they equal? $isEqual');
  print('Logic check result: $isLogicTrue');

  String checkTernary = (sum > 50) ? 'Sum is large' : 'Sum is small';
  print('Ternary result: $checkTernary');

  Set<int> uniqueNumbers = {1, 2, 3, 3, 4, 5};
  uniqueNumbers.add(6);
  uniqueNumbers.remove(2);
  print('Set after add and remove: $uniqueNumbers');

  Map<String, dynamic> studentMap = {
    'id': 'HE123456',
    'name': 'Nguyen Van A',
    'age': 21
  };

  studentMap['score'] = 9.5;
  print('Map current data: $studentMap');
  print('Student ID from Map: ${studentMap['id']}');

  print('\n===================================================');
}
