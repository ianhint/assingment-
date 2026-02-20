
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/alarm_model.dart';

class AlarmStorageService {
  static const String _alarmsKey = 'alarms_list';

  static Future<void> saveAlarms(List<AlarmModel> alarms) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final alarmsJson = alarms.map((alarm) => alarm.toJson()).toList();
      await prefs.setString(_alarmsKey, jsonEncode(alarmsJson));
    } catch (e) {
      print('Error saving alarms: $e');
    }
  }

  static Future<List<AlarmModel>> loadAlarms() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? alarmsString = prefs.getString(_alarmsKey);

      if (alarmsString != null) {
        final List<dynamic> alarmsJson = jsonDecode(alarmsString);
        return alarmsJson.map((json) => AlarmModel.fromJson(json)).toList();
      }
    } catch (e) {
      print('Error loading alarms: $e');
    }

    return [
      AlarmModel(id: 1, time: '10:31 pm', isEnabled: true),
      AlarmModel(id: 2, time: '10:32 pm', isEnabled: false),
      AlarmModel(id: 3, time: '10:33 pm', isEnabled: true),
    ];
  }

  // Add new alarm
  static Future<void> addAlarm(List<AlarmModel> currentAlarms, String time) async {
    final int newId = currentAlarms.isEmpty
        ? 1
        : currentAlarms.map((a) => a.id).reduce((a, b) => a > b ? a : b) + 1;

    currentAlarms.add(AlarmModel(
      id: newId,
      time: time,
      isEnabled: true,
    ));

    await saveAlarms(currentAlarms);
  }

  static Future<void> updateAlarm(List<AlarmModel> currentAlarms, int id, AlarmModel updatedAlarm) async {
    final index = currentAlarms.indexWhere((alarm) => alarm.id == id);
    if (index != -1) {
      currentAlarms[index] = updatedAlarm;
      await saveAlarms(currentAlarms);
    }
  }

  static Future<void> deleteAlarm(List<AlarmModel> currentAlarms, int id) async {
    currentAlarms.removeWhere((alarm) => alarm.id == id);
    await saveAlarms(currentAlarms);
  }
}