import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:todo_api/todoHomeScreen.dart';

void main(){
  runApp(TodoApi());
}
class TodoApi extends StatelessWidget {
  const TodoApi({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.amberAccent
      ),
      home: Todohomescreen(),
    );
  }
}
