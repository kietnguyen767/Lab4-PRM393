// lib/screens/home_screen.dart

import 'package:flutter/material.dart';
import 'exercise_1_screen.dart';
import 'exercise_2_screen.dart';
import 'exercise_3_screen.dart';
import 'exercise_4_screen.dart';
import 'exercise_5_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lab 4 - Flutter UI'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildNavButton(context, 'Bài tập 1: Basic Widgets', const Exercise1Screen()),
            _buildNavButton(context, 'Bài tập 2: Input Widgets', const Exercise2Screen()),
            _buildNavButton(context, 'Bài tập 3: Basic Layouts', const Exercise3Screen()),
            _buildNavButton(context, 'Bài tập 4: App Structure & Theme', const Exercise4Screen()),
            _buildNavButton(context, 'Bài tập 5: Debugging UI', const Exercise5Screen()),
          ],
        ),
      ),
    );
  }

  // Hàm hỗ trợ tạo nút bấm để code gọn gàng hơn
  Widget _buildNavButton(BuildContext context, String title, Widget screen) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: ElevatedButton(
        onPressed: () {
          // Chuyển hướng sang màn hình tương ứng
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        },
        child: Text(title),
      ),
    );
  }
}