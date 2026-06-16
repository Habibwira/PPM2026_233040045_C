import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            Icon(Icons.home, size: 32, color: Colors.red),
            Icon(Icons.search, size: 32, color: Colors.green),
            Icon(Icons.favorite, size: 32, color: Colors.purple),
            Icon(Icons.person, size: 32, color: Colors.orange),
          ],
        ),
      ),
    ),
  ));
}