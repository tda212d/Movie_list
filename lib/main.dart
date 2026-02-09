import 'package:flutter/material.dart';
import 'movie_list.dart'; // เดี๋ยวเราจะสร้างไฟล์นี้กัน

void main() {
  runApp(const MyMovies());
}

class MyMovies extends StatelessWidget {
  const MyMovies({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Movies',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange, // สีธีมแอป
      ),
      home: const MovieList(), // เรียกใช้หน้าจอรายการหนัง
    );
  }
}