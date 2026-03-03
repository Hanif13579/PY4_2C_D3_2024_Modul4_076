import 'package:flutter/material.dart';
import '../../services/mongo_service.dart';
import '../models/log_model.dart';

class LogController {
  final ValueNotifier<List<LogModel>> logsNotifier = ValueNotifier([]);
  final ValueNotifier<List<LogModel>> filteredLogs = ValueNotifier([]);

  static const List<String> categories = [
    'Umum',
    'Pekerjaan',
    'Pribadi',
    'Urgent',
  ];

  LogController() {
    fetchLogs();
  }

  Future<void> addLog(String title, String desc, String category) async {
    final newLog = LogModel(
      title: title,
      description: desc,
      timestamp: DateTime.now(),
      category: category,
    );

    await MongoService().insertLog(newLog);
    await fetchLogs();
  }

  Future<void> updateLog(int index, String title, String desc, String category) async {
    final selectedLog = filteredLogs.value[index];

    final updatedLog = LogModel(
      id: selectedLog.id,
      title: title,
      description: desc,
      timestamp: DateTime.now(),
      category: category,
    );

    await MongoService().updateLog(updatedLog);
    await fetchLogs();
  }

  Future<void> removeLog(int index) async {
    final selectedLog = filteredLogs.value[index];

    if (selectedLog.id != null) {
      await MongoService().deleteLog(selectedLog.id!);
      await fetchLogs();
    }
  }

  void searchLog(String query) {
    if (query.isEmpty) {
      filteredLogs.value = logsNotifier.value;
    } else {
      filteredLogs.value = logsNotifier.value
          .where((log) =>
              log.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  Future<void> fetchLogs() async {
    final dataFromCloud = await MongoService().getLogs();
    logsNotifier.value = dataFromCloud;
    filteredLogs.value = dataFromCloud;
    debugPrint("DATA FETCHED FROM CLOUD");
  }
}