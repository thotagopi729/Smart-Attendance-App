import 'package:flutter/material.dart';

class StudentListScreen extends StatelessWidget {
  const StudentListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Class / Student List"),
      ),
      body: const Center(
        child: Text(
          "Student List Screen",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
