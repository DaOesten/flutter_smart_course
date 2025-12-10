import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/pages/todo_list_page.dart';
import 'src/providers/task_provider.dart';
import 'src/theme/theme.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => TaskProvider(),
      child: MaterialApp(
        theme: AppTheme.lightTheme,
        home: TodoListPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
