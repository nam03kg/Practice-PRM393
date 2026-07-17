import 'dart:async';

Future<String> fetchUserData() async {
  await Future.delayed(const Duration(seconds: 1));
  return "User_Data_Success";
}

Stream<int> countStream(int max) async* {
  for (int i = 1; i <= max; i++) {
    await Future.delayed(const Duration(milliseconds: 500));
    yield i;
  }
}

void main() async {
  print('===================================================');
  print('🚀 LAB 2 - EXERCISE 5: ASYNC & NULL SAFETY');
  print('===================================================\n');

  String? nickname;
  print('Fallback result: ${nickname ?? "Guest"}');

  nickname = "FlutterDev";
  print('Length via safe operator: ${nickname?.length}');
  print('Forced uppercase: ${nickname!.toUpperCase()}');

  print('\n⏳ Requesting user data from server...');
  String result = await fetchUserData();
  print('✅ Server response: $result');

  print('\n📡 Listening to Stream pipeline:');
  await for (int value in countStream(3)) {
    print(' Stream value received: $value');
  }

  print('\n===================================================');
}
