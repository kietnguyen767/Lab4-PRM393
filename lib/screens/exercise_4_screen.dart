// lib/screens/exercise_4_screen.dart

import 'package:flutter/material.dart';

class Exercise4Screen extends StatefulWidget {
  const Exercise4Screen({super.key});

  @override
  State<Exercise4Screen> createState() => _Exercise4ScreenState();
}

class _Exercise4ScreenState extends State<Exercise4Screen> {
  bool _isDarkMode = false; // Trạng thái lưu trữ chế độ sáng/tối

  @override
  Widget build(BuildContext context) {
    // Chúng ta bọc Scaffold trong một Widget Theme để ghi đè theme hiện tại
    return Theme(
      data: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Bài 4: App Structure'),
          actions: [
            // Nút chuyển đổi Dark Mode
            IconButton(
              icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                setState(() {
                  _isDarkMode = !_isDarkMode; // Cập nhật trạng thái
                });
              },
            ),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                _isDarkMode ? 'Chế độ: TỐI (Dark Mode)' : 'Chế độ: SÁNG (Light Mode)',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              const Text('Nhấn vào biểu tượng mặt trăng/mặt trời trên AppBar\nhoặc nút dấu + bên dưới để đổi giao diện.', textAlign: TextAlign.center),
            ],
          ),
        ),
        // Nút nổi ở góc phải dưới
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            setState(() {
              _isDarkMode = !_isDarkMode;
            });
          },
          child: const Icon(Icons.color_lens),
        ),
      ),
    );
  }
}