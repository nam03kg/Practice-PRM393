import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 1 Custom UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false,
      home: const CustomHomeScreen(),
    );
  }
}

class CustomHomeScreen extends StatelessWidget {
  const CustomHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 1 - Custom UI Layout'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Welcome Card using Container
              Container(
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(15.0),
                  border: Border.all(color: Colors.teal, width: 2),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.school, size: 50, color: Colors.teal),
                    SizedBox(height: 10),
                    Text(
                      'Welcome to Flutter!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Building cross-platform apps easily.',
                      style: TextStyle(fontSize: 16, color: Colors.black87),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),

              // Student Info Rows
              const Text(
                'Student Information',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const Divider(thickness: 1.5),

              // Row 1
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Icon(Icons.person, color: Colors.grey),
                    SizedBox(width: 15),
                    Text('Name: ', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('Nguyen Van A'), // Thay bằng tên của bạn
                  ],
                ),
              ),

              // Row 2
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Row(
                  children: [
                    Icon(Icons.badge, color: Colors.grey),
                    SizedBox(width: 15),
                    Text('Student ID: ', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('HE123456'), // Thay bằng mã sinh viên của bạn
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Interactive Action Button
              ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Hello from Flutter Custom UI!')),
                  );
                },
                icon: const Icon(Icons.touch_app),
                label: const Text('Tap Me!'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}