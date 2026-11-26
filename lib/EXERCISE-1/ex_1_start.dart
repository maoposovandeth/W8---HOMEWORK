import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];

List<Widget> getLabels() {
  return colors.map((item) => Label(item)).toList();
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
              // TODO
              for (var i = 0; i < colors.length; i++) Text(colors[i]),
              // i = 0 line starts counting from 0
              // i < colors.length line count 1 to whatever it is in the array
              //text(red) to green
              Label("Method 2: Map", bold: true),
              // TODO
              ...colors.map((item) => Label(item)).toList(),
              // It takes every color in your list, turns each one into a Label widget,
              // and unpacks them all directly onto the screen.
              Label("Method 23: Dedicated Function", bold: true),
              // TODO
              ...getLabels(),
              // takes all the labels from it, and puts them on the screen one by one
            ],
          ),
        ),
      ),
    ),
  );
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}
