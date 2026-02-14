import 'package:flutter/material.dart';
import 'package:repository_template/common/colors/app_colors.dart';
import 'package:repository_template/common/typography/app_typography.dart';
import 'package:repository_template/ui/screens/todo/todo_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Todo list', style: AppTypography.bold16),
        actions: [
          InkWell(
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TodoInfoScreen())),
            child: Icon(Icons.add, color: AppColors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            InkWell(
              onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => TodoInfoScreen())),
              child: ListTile(
                leading: Checkbox(value: false, onChanged: (value) => print(value)),
                title: Text('Example todo', style: AppTypography.regular14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
