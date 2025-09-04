import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../data/student_data.dart';

enum AttendanceStatus { present, absent, unmarked }

class AttendanceScreen extends StatefulWidget {
  const AttendanceScreen({super.key});

  @override
  State<AttendanceScreen> createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  late List<AttendanceStatus> _attendance;

  @override
  void initState() {
    super.initState();
    _attendance = List<AttendanceStatus>.filled(mockStudents.length, AttendanceStatus.unmarked);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: ListView.builder(
        itemCount: mockStudents.length,
        itemBuilder: (context, index) {
          final student = mockStudents[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                child: Text(student.name[0]),
              ),
              title: Text(student.name),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  _buildAttendanceButton(index, AttendanceStatus.present, 'Present', Colors.green),
                  const SizedBox(width: 8),
                  _buildAttendanceButton(index, AttendanceStatus.absent, 'Absent', Colors.red),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement save attendance functionality
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Attendance saved!'),
            ),
          );
        },
        child: const Icon(Icons.save),
      ),
    );
  }

  Widget _buildAttendanceButton(int index, AttendanceStatus status, String label, Color color) {
    final isSelected = _attendance[index] == status;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _attendance[index] = isSelected ? AttendanceStatus.unmarked : status;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? color : Colors.grey,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(label),
    );
  }
}
