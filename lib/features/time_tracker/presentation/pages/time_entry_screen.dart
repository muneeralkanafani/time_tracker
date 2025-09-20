import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../domain/entities/time_entry.dart';
import '../providers/time_tracker_provider.dart';
import '../widgets/add_project_dialog.dart';
import '../widgets/add_task_dialog.dart';

class AddTimeEntryScreen extends StatefulWidget {
  final TimeEntry? initialTimeEntry;

  const AddTimeEntryScreen({super.key, this.initialTimeEntry});

  @override
  State<AddTimeEntryScreen> createState() => _AddTimeEntryScreenState();
}

class _AddTimeEntryScreenState extends State<AddTimeEntryScreen> {
  late TextEditingController _totalController;
  late TextEditingController _noteController;
  String? _selectedProjectId;
  String? _selectedTaskId;
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _totalController = TextEditingController(
      text: widget.initialTimeEntry?.totalTime.toString() ?? '',
    );
    _noteController = TextEditingController(
      text: widget.initialTimeEntry?.notes ?? '',
    );
    _selectedDate = widget.initialTimeEntry?.date ?? DateTime.now();
    _selectedProjectId = widget.initialTimeEntry?.projectId;
    _selectedTaskId = widget.initialTimeEntry?.taskId;
  }

  @override
  Widget build(BuildContext context) {
    final timeTrackerProvider = Provider.of<TimeTrackerProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.initialTimeEntry == null
              ? 'Add Time Entry'
              : 'Edit Time Entry',
        ),
        backgroundColor: Colors.cyan[800],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: buildProjectDropdown(timeTrackerProvider),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: buildTaskDropdown(timeTrackerProvider),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: buildDateField(_selectedDate),
            ),
            buildTextField(
              _totalController,
              'Totla Time (in hours)',
              TextInputType.numberWithOptions(decimal: true),
            ),
            buildTextField(_noteController, 'Note', TextInputType.text),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.cyan.shade800,
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 50),
          ),
          onPressed: _saveExpense,
          child: Text('Save Time Entry'),
        ),
      ),
    );
  }

  void _saveExpense() {
    final isEditing = widget.initialTimeEntry != null;
    final total = double.tryParse(_totalController.text);
    if (!isEditing) {
      if (_totalController.text.isEmpty ||
          total == null ||
          _selectedProjectId == null ||
          _selectedTaskId == null ||
          _noteController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Please fill in all required fields!')),
        );
        return;
      }
    }
    final timeEntry = TimeEntry(
      id: widget.initialTimeEntry?.id ?? DateTime.now().toString(),
      date: _selectedDate,
      projectId: _selectedProjectId ?? widget.initialTimeEntry?.projectId ?? '',
      taskId: _selectedTaskId ?? widget.initialTimeEntry?.taskId ?? '',
      totalTime: total ?? widget.initialTimeEntry?.totalTime ?? 0.0,
      notes:
          _noteController.text.isNotEmpty
              ? _noteController.text
              : widget.initialTimeEntry?.notes ?? '',
    );
    Provider.of<TimeTrackerProvider>(
      context,
      listen: false,
    ).addOrUpdateExpense(timeEntry);
    Navigator.pop(context);
  }

  Widget buildTextField(
    TextEditingController controller,
    String hint,
    TextInputType type,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey, width: 1.0),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey, width: 1.0),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.cyan.shade800, width: 2),
          ),
        ),
        keyboardType: type,
      ),
    );
  }

  Widget buildDateField(DateTime selectedDate) {
    return GestureDetector(
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: selectedDate,
          firstDate: DateTime(2000),
          lastDate: DateTime(2100),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.light(primary: Colors.cyan.shade800),
              ),
              child: child!,
            );
          },
        );
        if (picked != null && picked != selectedDate) {
          setState(() {
            _selectedDate = picked;
          });
        }
      },
      child: InputDecorator(
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(width: 1.0, color: Colors.grey),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Date: ${DateFormat('yyyy-MM-dd').format(selectedDate)}"),
            Icon(Icons.calendar_today),
          ],
        ),
      ),
    );
  }

  Widget buildProjectDropdown(TimeTrackerProvider provider) {
    return DropdownButtonFormField<String>(
      value: _selectedProjectId,
      onChanged: (newValue) {
        if (newValue == 'New') {
          showDialog(
            context: context,
            builder:
                (context) => AddProjectDialog(
                  onAdd: (newCategory) {
                    setState(() {
                      _selectedProjectId = newCategory.id;
                      provider.addProject(newCategory);
                    });
                  },
                ),
          );
        } else {
          setState(() => _selectedProjectId = newValue);
        }
      },
      items:
          provider.projects.map<DropdownMenuItem<String>>((project) {
              return DropdownMenuItem<String>(
                value: project.id,
                child: Text(project.name),
              );
            }).toList()
            ..add(
              DropdownMenuItem(value: "New", child: Text("Add New Project")),
            ),
      decoration: InputDecoration(
        hintText: 'Project',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.cyan.shade800, width: 2),
        ),
      ),
    );
  }

  Widget buildTaskDropdown(TimeTrackerProvider provider) {
    return DropdownButtonFormField<String>(
      value: _selectedTaskId,
      onChanged: (newValue) {
        if (newValue == 'New') {
          showDialog(
            context: context,
            builder:
                (context) => AddTaskDialog(
                  onAdd: (newTag) {
                    provider.addTask(newTag);
                    setState(() => _selectedTaskId = newTag.id);
                  },
                ),
          );
        } else {
          setState(() => _selectedTaskId = newValue);
        }
      },
      items:
          provider.tasks.map<DropdownMenuItem<String>>((tag) {
              return DropdownMenuItem<String>(
                value: tag.id,
                child: Text(tag.name),
              );
            }).toList()
            ..add(DropdownMenuItem(value: "New", child: Text("Add New Task"))),
      decoration: InputDecoration(
        hintText: 'Task',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey, width: 1.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey, width: 1.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.cyan.shade800, width: 2),
        ),
      ),
    );
  }
}
