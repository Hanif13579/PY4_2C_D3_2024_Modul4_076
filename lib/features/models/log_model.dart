import 'package:mongo_dart/mongo_dart.dart';
class LogModel {
  final ObjectId? id; 
  final String title;
  final DateTime timestamp;
  final String description;
  final String category;

  LogModel({
    this.id, 
    required this.title,
    required this.timestamp,
    required this.description,
    this.category = 'Umum',
  });

  factory LogModel.fromMap(Map<String, dynamic> map) {
    return LogModel(
      id: map['_id'] as ObjectId?, 
      title: map['title'],
      timestamp: map['timestamp'],
      description: map['description'],
      category: map['category'] ?? 'Umum',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      '_id': id ?? ObjectId(), 
      'title': title,
      'timestamp': timestamp,
      'description': description,
      'category': category,
    };
  }
}