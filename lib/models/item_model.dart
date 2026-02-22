// lib/models/item_model.dart

import 'package:flutter/material.dart';

// Lớp ItemModel đại diện cho một mục dữ liệu trong danh sách
class ItemModel {
  final String title;
  final String description;
  final IconData icon;

  ItemModel({
    required this.title,
    required this.description,
    required this.icon,
  });
}