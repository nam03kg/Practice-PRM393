import 'dart:async';

void main() {
  print('===================================================');
  print('🚀 LAB 3 - EXERCISE 3: ASYNC + MICROTASK DEBUGGING');
  print('===================================================\n');

  print('1. Main function starts (Synchronous)');

  Future(() {
    print('4. Future callback executed (Event Queue)');
  });

  scheduleMicrotask(() {
    print('3. Microtask callback executed (Microtask Queue)');
  });

  print('2. Main function ends (Synchronous)');

  print('\n===================================================');
}
