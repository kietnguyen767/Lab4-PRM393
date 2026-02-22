// lib/screens/exercise_3_screen.dart

import 'package:flutter/material.dart';
import '../models/item_model.dart'; // Import model chúng ta đã tạo

class Exercise3Screen extends StatelessWidget {
  const Exercise3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    // Tạo danh sách dữ liệu mẫu
    final List<ItemModel> items = [
      ItemModel(title: 'Học Flutter', description: 'Cơ bản về UI', icon: Icons.book),
      ItemModel(title: 'Làm bài tập', description: 'Hoàn thành Lab 4', icon: Icons.task),
      ItemModel(title: 'Sửa lỗi', description: 'Debugging ứng dụng', icon: Icons.bug_report),
      ItemModel(title: 'Nộp bài', description: 'Gửi lên hệ thống', icon: Icons.send),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Bài 3: Bố Cục Cơ Bản')),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding cho toàn bộ nội dung
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Row để hiển thị tiêu đề và một nút hành động
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Danh sách công việc',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                IconButton(
                  icon: const Icon(Icons.add_circle, color: Colors.blue, size: 30),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 10),
            
            // Expanded & ListView: Rất quan trọng! 
            // ListView cần nằm trong Expanded khi đặt trong Column để tránh lỗi tràn màn hình.
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  final item = items[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: Icon(item.icon, size: 36, color: Colors.deepPurple),
                      title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text(item.description),
                    ),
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