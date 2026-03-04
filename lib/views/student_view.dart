import 'package:flutter/material.dart';
import 'package:m1/viewModels/student_viewModel.dart';
import 'package:provider/provider.dart';

class StudentView extends StatelessWidget {
  const StudentView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<StudentViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: Text("My student card - MVVM"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Student Info Card
            _buildInfoCard(viewModel),
            const SizedBox(height: 30),
            // METHOD 2: Consumer - rebuilds ONLY this specific part
            _buildSubjectIndicator(),
            const SizedBox(height: 20),
            // METHOD 3: read() - for button actions
            _buildChangeButton(context),
            const SizedBox(height: 20),
            // METHOD 4: read() - for button actions
            _buildChangeGrade(context),
            const SizedBox(height: 20),
            // Subject list using Consumer
            _buildSubjectList(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(StudentViewModel viewModel) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue, width: 2),
      ),
      child: Column(
        children: [
          Text(
            "Student name : ${viewModel.name}",
            style: TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 10),
          Text(
            "Favourite Subject : ${viewModel.currentSubject}",
            style: TextStyle(fontSize: 20, color: Colors.green),
          ),

          const SizedBox(height: 10),
          Text(
            "Grade : ${viewModel.grade[viewModel.currentSubject]} %",
            style: TextStyle(fontSize: 20, color: Colors.black),
          ),
        ],
      ),
    );
  }

  Widget _buildSubjectIndicator() {
    return Consumer<StudentViewModel>(
      builder: (context, viewModel, child) {
        return Container(
          padding: EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          decoration: BoxDecoration(
            color: Colors.blue[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            "Subject : ${viewModel.currentIndex + 1} of ${viewModel.subjects.length}",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        );
      },
    );
  }

  Widget _buildChangeButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          context.read<StudentViewModel>().changeSubject();
        },
        child: Text("Change subject"),
      ),
    );
  }

  Widget _buildChangeGrade(BuildContext context) {
    return Consumer(
      builder: (context, viewMode, child) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            ElevatedButton(
              onPressed: () {
                context.read<StudentViewModel>().subtractGrade();
              },

              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text(
                "( - ) subtract grade",
                style: TextStyle(color: Colors.white),
              ),
            ),
            SizedBox(width: 30),
            ElevatedButton(
              onPressed: () {
                context.read<StudentViewModel>().addGrade();
              },

              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              child: Text(
                "( + ) add grade",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildSubjectList() {
    return Consumer<StudentViewModel>(
      builder: (context, viewModel, child) {
        return Column(
          children: [
            const Text(
              "Available subjects",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            Wrap(
              spacing: 8,
              runSpacing: 8,

              children: viewModel.subjects.map((subjects) {
                final isCurrent = subjects == viewModel.currentSubject;
                return Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isCurrent ? Colors.green : Colors.grey[200],
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Text(
                    subjects,
                    style: TextStyle(
                      color: isCurrent ? Colors.white : Colors.black,
                      fontWeight: isCurrent
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }
}
