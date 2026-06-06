import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Hello Flutter!',
              style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.w300,
                  color: Colors.red),
            ),
            SizedBox(height: 8),
            Text('Ini teks biasa dengan ukuran kecil',
                style: TextStyle(fontSize: 14, color: Colors.grey)),
          ],
        ),
      ),
    ),
  ));
}