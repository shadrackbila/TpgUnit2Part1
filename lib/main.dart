import 'package:flutter/material.dart';
import 'package:m1/viewModels/student_viewModel.dart';
import 'package:m1/views/student_view.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "student info app",
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ChangeNotifierProvider(
        create: (context) => StudentViewModel(),
        child: const StudentView(),
      ),
    );
  }
}
