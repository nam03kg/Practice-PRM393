import 'dart:convert';

class User {
  final String name;
  final String email;

  User({required this.name, required this.email});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      name: json['name'] as String,
      email: json['email'] as String,
    );
  }

  @override
  String toString() => 'User(name: $name, email: $email)';
}

Future<List<User>> fetchAndParseUsers() async {
  await Future.delayed(const Duration(seconds: 1));

  String mockJsonResponse = '''
  [
    {"name": "Nguyen Van A", "email": "anv@example.com"},
    {"name": "Tran Thi B", "email": "btt@example.com"},
    {"name": "Le Van C", "email": "clv@example.com"}
  ]
  ''';

  List<dynamic> decodedJson = jsonDecode(mockJsonResponse) as List<dynamic>;

  return decodedJson.map((item) => User.fromJson(item as Map<String, dynamic>)).toList();
}

void main() async {
  print('===================================================');
  print('🚀 LAB 3 - EXERCISE 2: USER REPOSITORY WITH JSON');
  print('===================================================\n');

  print('⏳ Requesting and parsing users data from simulated API...');

  List<User> users = await fetchAndParseUsers();

  print('✅ Successfully parsed user objects:');
  for (var user in users) {
    print(' - $user');
  }

  print('\n===================================================');
}
