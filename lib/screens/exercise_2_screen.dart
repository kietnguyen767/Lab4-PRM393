// lib/screens/exercise_2_screen.dart

import 'package:flutter/material.dart';

class Exercise2Screen extends StatefulWidget {
  const Exercise2Screen({super.key});

  @override
  State<Exercise2Screen> createState() => _Exercise2ScreenState();
}

class _Exercise2ScreenState extends State<Exercise2Screen> {
  // Các biến lưu trữ trạng thái (State)
  double _sliderValue = 50.0;
  bool _switchValue = false;
  int _radioValue = 1;
  DateTime? _selectedDate;

  // Hàm xử lý chọn ngày
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài 2: Widget Nhập Liệu')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. Slider
            const Text('Điều chỉnh âm lượng:', style: TextStyle(fontSize: 18)),
            Slider(
              value: _sliderValue,
              min: 0,
              max: 100,
              divisions: 10, // Chia mức độ
              label: _sliderValue.round().toString(),
              onChanged: (double value) {
                setState(() {
                  _sliderValue = value;
                });
              },
            ),

            const Divider(),

            // 2. Switch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Bật thông báo:', style: TextStyle(fontSize: 18)),
                Switch(
                  value: _switchValue,
                  onChanged: (bool value) {
                    setState(() {
                      _switchValue = value;
                    });
                  },
                ),
              ],
            ),

            const Divider(),

            // 3. RadioListTile
            const Text('Chọn phương thức thanh toán:', style: TextStyle(fontSize: 18)),
            RadioListTile<int>(
              title: const Text('Tiền mặt'),
              value: 1,
              groupValue: _radioValue,
              onChanged: (int? value) {
                setState(() { _radioValue = value!; });
              },
            ),
            RadioListTile<int>(
              title: const Text('Thẻ tín dụng'),
              value: 2,
              groupValue: _radioValue,
              onChanged: (int? value) {
                setState(() { _radioValue = value!; });
              },
            ),

            const Divider(),

            // 4. DatePicker
            Row(
              children: [
                ElevatedButton(
                  onPressed: () => _selectDate(context),
                  child: const Text('Chọn ngày'),
                ),
                const SizedBox(width: 20),
                Text(
                  _selectedDate == null 
                      ? 'Chưa chọn ngày' 
                      : '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}