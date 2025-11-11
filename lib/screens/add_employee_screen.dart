import 'package:flutter/material.dart';
import '../models/employee_model.dart';
import '../db/hive_boxes.dart';

class AddEmployeeScreen extends StatefulWidget {
  const AddEmployeeScreen({super.key});

  @override
  State<AddEmployeeScreen> createState() => _AddEmployeeScreenState();
}

class _AddEmployeeScreenState extends State<AddEmployeeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _roleController = TextEditingController();
  final _salaryController = TextEditingController();

  void _saveEmployee() {
    if (_formKey.currentState!.validate()) {
      final newemp = Employee(
        name: _nameController.text,
        role: _roleController.text,
        salary: double.tryParse(_salaryController.text) ?? 0.0,
      );
      final box = Boxes.getEmployees();
      box.add(newemp);

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Employee")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: "Name"),
                validator: (value) => value!.isEmpty ? "Enter name" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _roleController,
                decoration: InputDecoration(labelText: "Role"),
                validator: (value) => value!.isEmpty ? "Enter Role" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _salaryController,
                decoration: InputDecoration(labelText: "Salary"),
                validator: (value) => value!.isEmpty ? "Enter Salary" : null,
              ),
              const SizedBox(height: 16),
              ElevatedButton(onPressed: _saveEmployee, child: Text("Save")),
            ],
          ),
        ),
      ),
    );
  }
}
