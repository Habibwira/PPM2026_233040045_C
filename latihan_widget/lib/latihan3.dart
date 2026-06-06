import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(width: 70, height: 70, color: Colors.red),
            Container(width: 70, height: 70, color: Colors.green),
            Container(width: 70, height: 70, color: Colors.blue),
          ],
        ),
      ),
    ),
  ));
}