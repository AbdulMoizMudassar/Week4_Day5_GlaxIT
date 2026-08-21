import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentScreen(),
    );
  }
}

class StudentScreen extends StatelessWidget {
  StudentScreen({super.key});

  final List<Map<String, String>> students = [
    {
      "name": "Ali",
      "course": "Flutter",
    },
    {
      "name": "Ahmed",
      "course": "Dart",
    },
    {
      "name": "Usman",
      "course": "Flutter",
    },
    {
      "name": "Hassan",
      "course": "Dart",
    },
    {
      "name": "Bilal",
      "course": "Flutter",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Student List"),
      ),

      body: ListView.builder(
        itemCount: students.length,

        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: CircleAvatar(
                child: Text(
                  students[index]["name"]![0],
                ),
              ),

              title: Text(
                students[index]["name"]!,
              ),

              subtitle: Text(
                students[index]["course"]!,
              ),

              trailing: const Icon(
                Icons.arrow_forward,
              ),
            ),
          );
        },
      ),
    );
  }
}