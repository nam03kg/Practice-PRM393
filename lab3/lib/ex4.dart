import 'dart:async';

void main() async {
  print('===================================================');
  print('🚀 LAB 3 - EXERCISE 4: STREAM TRANSFORMATION');
  print('===================================================\n');

  Stream<int> numberStream = Stream<int>.fromIterable([1, 2, 3, 4, 5]);

  Stream<int> transformedStream = numberStream
      .map((number) => number * number)
      .where((squaredNumber) => squaredNumber % 2 == 0);

  print('📡 Listening to transformed and filtered stream events:');

  await for (var value in transformedStream) {
    print(' Emitted item (Even Square): $value');
  }

  print('\n===================================================');
}
