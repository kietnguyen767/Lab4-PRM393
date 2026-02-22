// lib/screens/exercise_5_screen.dart

import 'package:flutter/material.dart';

class Exercise5Screen extends StatefulWidget {
  const Exercise5Screen({super.key});

  @override
  State<Exercise5Screen> createState() => _Exercise5ScreenState();
}

class _Exercise5ScreenState extends State<Exercise5Screen> {
  String _status = "Chưa cập nhật"; // Dùng để test setState

  // 3. Fix state update issue by adding setState()
  void _updateState() {
    setState(() {
      _status = "Đã cập nhật trạng thái thành công!";
    });
  }

  // 4. Fix DatePicker build context errors
  // Lỗi thường gặp: gọi showDatePicker khi context chưa sẵn sàng hoặc sai context.
  // Cách sửa: Đảm bảo truyền đúng BuildContext của widget hiện tại.
  Future<void> _showFixedDatePicker(BuildContext context) async {
    await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 5: Gỡ lỗi UI')),
      body: Column(
        children: [
          // 2. Fix overflow in small screens using SingleChildScrollView
          // Giả lập một hàng ngang chứa quá nhiều nội dung gây tràn viền (Overflow),
          // được sửa bằng cách bọc trong SingleChildScrollView với hướng cuộn ngang.
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('Khắc phục Overflow (Cuộn ngang để xem):', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(10, (index) => 
                Container(
                  margin: const EdgeInsets.all(8),
                  padding: const EdgeInsets.all(16),
                  color: Colors.blue.shade100,
                  child: Text('Hộp thứ $index'),
                )
              ),
            ),
          ),
          
          const Divider(),

          // Phần test setState và DatePicker
          Text('Trạng thái: $_status'),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: _updateState,
                child: const Text('Test setState()'),
              ),
              // Nút này dùng Builder để đảm bảo lấy đúng context của widget tree hiện tại
              Builder(
                builder: (BuildContext innerContext) {
                  return ElevatedButton(
                    onPressed: () => _showFixedDatePicker(innerContext),
                    child: const Text('Mở DatePicker'),
                  );
                }
              ),
            ],
          ),

          const Divider(),
          const Text('Khắc phục ListView trong Column:', style: TextStyle(fontWeight: FontWeight.bold)),

          // 1. Fix ListView inside Column using Expanded
          // Nếu không có Expanded, ListView sẽ báo lỗi vì Column không giới hạn chiều cao.
          Expanded(
            child: ListView.builder(
              itemCount: 20,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: const Icon(Icons.check_circle, color: Colors.green),
                  title: Text('Mục danh sách $index (Đã bọc Expanded)'),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}