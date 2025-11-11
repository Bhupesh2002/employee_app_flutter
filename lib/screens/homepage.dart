import 'package:employee_app/models/employee_model.dart';
import 'package:employee_app/screens/add_employee_screen.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../db/hive_boxes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final employeeBox = Boxes.getEmployees();

    return Scaffold(
      appBar: AppBar(title: const Text("Employee App"), centerTitle: true),
      body: ValueListenableBuilder(
        valueListenable: employeeBox.listenable(),
        builder: (context, Box<Employee> box, _) {
          if (box.values.isEmpty) {
            return const Center(child: Text("No Employees Found!"));
          }
          final employees = box.values.toList().cast<Employee>();

          return ListView.builder(
            itemCount: employees.length,
            itemBuilder: (context, index) {
              final emp = employees[index];
              return Card(
                margin: EdgeInsets.symmetric(vertical: 8.0),
                child: ListTile(
                  title: Text(emp.name),
                  subtitle: Text(
                    "${emp.role} - Rs.${emp.salary.toStringAsFixed(2)}",
                  ),
                  trailing: IconButton(
                    onPressed: () {
                      emp.delete();
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEmployeeScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
