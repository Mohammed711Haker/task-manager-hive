import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/task_model.dart';

class AddTaskScreen extends StatefulWidget {
  final TaskModel? task;

  const AddTaskScreen({
    super.key,
    this.task,
  });

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();

  final descriptionController = TextEditingController();

  String selectedTaskType = 'يومي';

  String selectedPriority = 'Medium';

  DateTime? selectedDate;

  bool isLoading = false;

  final List<String> taskTypes = [
    'يومي',
    'أسبوعي',
    'شهري',
    'سنوي',
  ];

  final List<String> priorities = [
    'High',
    'Medium',
    'Low',
  ];

  @override
  void initState() {
    super.initState();

    if (widget.task != null) {
      titleController.text = widget.task!.title;

      descriptionController.text = widget.task!.description;

      selectedTaskType = widget.task!.taskType;

      selectedDate = widget.task!.dueDate;

      selectedPriority = widget.task!.priority;
    }
  }

  Color getPriorityColor(
    String priority,
  ) {
    switch (priority) {
      case 'High':
        return Colors.red;

      case 'Medium':
        return Colors.orange;

      case 'Low':
        return Colors.green;

      default:
        return Colors.blue;
    }
  }

  Future<void> pickDate() async {
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2035),
    );

    if (pickedDate != null) {
      setState(() {
        selectedDate = pickedDate;
      });
    }
  }

  Future<void> saveTask() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    final box = Hive.box<TaskModel>(
      'tasksBox',
    );

    if (widget.task != null) {
      widget.task!.title = titleController.text.trim();

      widget.task!.description = descriptionController.text.trim();

      widget.task!.taskType = selectedTaskType;

      widget.task!.dueDate = selectedDate;

      widget.task!.priority = selectedPriority;

      await widget.task!.save();
    } else {
      final task = TaskModel(
        title: titleController.text.trim(),
        description: descriptionController.text.trim(),
        taskType: selectedTaskType,
        dueDate: selectedDate,
        priority: selectedPriority,
      );

      await box.add(task);
    }

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.task == null ? 'تمت إضافة المهمة 🚀' : 'تم تحديث المهمة ✨',
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  void dispose() {
    titleController.dispose();

    descriptionController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.task == null ? 'إضافة مهمة' : 'تعديل المهمة',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'عنوان المهمة',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: titleController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'الرجاء إدخال عنوان المهمة';
                    }

                    return null;
                  },
                  decoration: const InputDecoration(
                    hintText: 'مثال: إنهاء المشروع',
                    prefixIcon: Icon(
                      Icons.task_alt,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  'وصف المهمة',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: descriptionController,
                  maxLines: 4,
                  decoration: const InputDecoration(
                    hintText: 'اكتب تفاصيل المهمة هنا...',
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  'نوع المهمة',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                DropdownButtonFormField<String>(
                  value: selectedTaskType,
                  items: taskTypes.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        selectedTaskType = value;
                      });
                    }
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  'الأولوية',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Row(
                  children: priorities.map((priority) {
                    final isSelected = selectedPriority == priority;

                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(
                          right: 8,
                        ),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedPriority = priority;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(
                              milliseconds: 250,
                            ),
                            padding: const EdgeInsets.symmetric(
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? getPriorityColor(
                                      priority,
                                    )
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(
                                16,
                              ),
                              border: Border.all(
                                color: getPriorityColor(
                                  priority,
                                ),
                                width: 1.5,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                priority,
                                style: TextStyle(
                                  color: isSelected
                                      ? Colors.white
                                      : getPriorityColor(
                                          priority,
                                        ),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(
                  height: 20,
                ),
                const Text(
                  'تاريخ الاستحقاق',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                InkWell(
                  onTap: pickDate,
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Theme.of(
                        context,
                      ).cardColor,
                      borderRadius: BorderRadius.circular(
                        16,
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.calendar_month,
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Text(
                          selectedDate == null
                              ? 'اختر تاريخ المهمة'
                              : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: FilledButton(
                    onPressed: isLoading ? null : saveTask,
                    child: isLoading
                        ? const SizedBox(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : Text(
                            widget.task == null ? 'حفظ المهمة' : 'تحديث المهمة',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
