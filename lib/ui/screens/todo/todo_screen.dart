import 'package:flutter/material.dart';
import 'package:repository_template/common/colors/app_colors.dart';
import 'package:repository_template/common/typography/app_typography.dart';

class TodoInfoScreen extends StatefulWidget {
  const TodoInfoScreen({super.key});

  @override
  State<TodoInfoScreen> createState() => _TodoInfoScreenState();
}

class _TodoInfoScreenState extends State<TodoInfoScreen> {
  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final _border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Colors.white, width: 1),
    );
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.gray,
        child: Text('save', style: AppTypography.regular14),
      ),
      appBar: AppBar(title: Text('Todo info', style: AppTypography.bold16)),
      body: SafeArea(
        minimum: const EdgeInsets.symmetric(horizontal: 16),
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('todo name', style: AppTypography.bold16),
              const SizedBox(height: 4),
              TextField(
                decoration: InputDecoration(
                  hintText: 'Enter todo name',
                  hintStyle: AppTypography.regular14,
                  border: _border,
                  enabledBorder: _border,
                  focusedBorder: _border,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
