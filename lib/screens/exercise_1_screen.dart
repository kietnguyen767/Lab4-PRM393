// lib/screens/exercise_1_screen.dart

import 'package:flutter/material.dart';

class Exercise1Screen extends StatelessWidget {
  const Exercise1Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 1: Các Widget Cơ Bản')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center, // Căn giữa nội dung
          children: [
            // 1. Text Widget
            const Text(
              'Chào mừng đến với Flutter!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.blue),
            ),
            const SizedBox(height: 16), // Tạo khoảng trống

            // 2. Image Widget (Sử dụng ảnh từ Internet cho tiện lợi)
            Image.network(
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
              height: 150,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 16),

            // 3. Icon Widget
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite, color: Colors.red, size: 40),
                SizedBox(width: 20),
                Icon(Icons.thumb_up, color: Colors.green, size: 40),
              ],
            ),
            const SizedBox(height: 16),

            // 4. Card & ListTile Widget
            Card(
              elevation: 4, // Độ đổ bóng
              child: ListTile(
                leading: const Icon(Icons.person, size: 40, color: Colors.blue),
                title: const Text('Nguyễn Văn A'),
                subtitle: const Text('Lập trình viên Flutter'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Hành động khi nhấn vào list tile
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Đã nhấn vào Card!')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}