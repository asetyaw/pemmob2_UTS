// lib/screens/add_task_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/task_model.dart';
import '../providers/task_provider.dart';

class AddTaskScreen extends StatefulWidget {
  // Menggunakan super parameter yang lebih modern
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  Priority _selectedPriority = Priority.normal;

  void _saveTask() {
    if (_titleController.text.isEmpty) {
      return;
    }

    // --- PEMANGGILAN METHOD INI YANG DIUBAH ---
    Provider.of<TaskProvider>(context, listen: false).addTask(
      title: _titleController.text,
      description: _descriptionController.text,
      priority: _selectedPriority,
    );

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Tugas Baru'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Judul Tugas',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.sentences,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi (Opsional)',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            const Text('Prioritas:', style: TextStyle(fontSize: 16)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildPriorityChip('Rendah', Priority.low, Colors.green),
                _buildPriorityChip('Normal', Priority.normal, Colors.orange),
                _buildPriorityChip('Tinggi', Priority.high, Colors.red),
              ],
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: _saveTask,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Simpan Tugas',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPriorityChip(String label, Priority priority, Color color) {
    return ChoiceChip(
      label: Text(label),
      selected: _selectedPriority == priority,
      onSelected: (_) {
        setState(() {
          _selectedPriority = priority;
        });
      },
      // --- MENGGUNAKAN withValues() YANG BARU ---
      selectedColor: color.withValues(alpha: 0.3),
      labelStyle: TextStyle(
        color: _selectedPriority == priority ? color : Colors.black,
      ),
    );
  }
}