import 'package:flutter/material.dart';

class TodoTitleField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final VoidCallback onSubmit;

  const TodoTitleField({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      style: const TextStyle(fontSize: 16),
      decoration: const InputDecoration(
        hintText: '새 할 일',
        border: InputBorder.none,
      ),
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => onSubmit(),
    );
  }
}
