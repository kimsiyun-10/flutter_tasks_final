import 'package:flutter/material.dart';
import '../models/task.dart';
import 'todo_title_field.dart';
import 'todo_description_field.dart';

class AddTaskBottomSheet extends StatefulWidget {
  final Function(Task) onSave; 
  const AddTaskBottomSheet({super.key, required this.onSave});

  @override
  State<AddTaskBottomSheet> createState() => _AddTaskBottomSheetState();
}

class _AddTaskBottomSheetState extends State<AddTaskBottomSheet> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final FocusNode titleFocus = FocusNode();

  bool isFavorite = false;
  bool showDescription = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      FocusScope.of(context).requestFocus(titleFocus);
    });
    titleController.addListener(() => setState(() {}));
  }

  void saveTodo() {
    final title = titleController.text.trim();
    if (title.isEmpty) return;

    final newTask = Task(
      title: title,
      description: descController.text.trim().isEmpty
          ? null
          : descController.text.trim(),
      isFavorite: isFavorite,
    );

    widget.onSave(newTask); // ✅ 엔티티 전달
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(left: 20, right: 20, top: 12, bottom: bottomInset),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TodoTitleField(
            controller: titleController,
            focusNode: titleFocus,
            onSubmit: saveTodo,
          ),
         
          
          if (showDescription)
            TodoDescriptionField(controller: descController),
        ],
      ),
    );
  }
}
