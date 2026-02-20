import 'package:figma_design_2/features/home/widgets/add_alarm_card.dart';
import 'package:flutter/material.dart';
import 'package:figma_design_2/features/home/model/alarm_model.dart';
import 'package:figma_design_2/features/home/service/service.dart';
import 'package:get/get.dart';
import 'dart:async';
import 'package:flutter/foundation.dart' show kDebugMode;


class AlarmController extends GetxController with WidgetsBindingObserver {
  var alarms = <AlarmModel>[].obs;
  var todayDate = ''.obs;
  var isAlarmPlaying = false.obs;
  var currentlyPlayingAlarm = Rx<AlarmModel?>(null);

  Timer? _alarmCheckerTimer;
  Timer? _alarmStopTimer;
  Timer? _snoozeTimer;

  @override
  void onInit() {
    super.onInit();
    WidgetsBinding.instance.addObserver(this);

    todayDate.value = _formatDate(DateTime.now());
    loadAlarms();
    startAlarmChecker();

    if (kDebugMode) {
      print(' Today\'s date: ${todayDate.value}');
    }
  }

  @override
  void onClose() {
    WidgetsBinding.instance.removeObserver(this);
    _alarmCheckerTimer?.cancel();
    _alarmStopTimer?.cancel();
    _snoozeTimer?.cancel();
    stopAlarm();
    super.onClose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      resetForNewDay();
    }
  }

  Future<void> loadAlarms() async {
    final loadedAlarms = await AlarmStorageService.loadAlarms();
    alarms.value = loadedAlarms;
  }

  void startAlarmChecker() {
    _alarmCheckerTimer?.cancel();
    _alarmCheckerTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      checkAlarms();
    });
  }

  void checkAlarms() {
    final now = DateTime.now();
    final currentTime = _formatTime(now);
    final currentDate = _formatDate(now);

    if (currentDate != todayDate.value) {
      todayDate.value = currentDate;
      for (var alarm in alarms) {
        alarm.isTriggeredToday = false;
      }
      alarms.refresh();
    }

    for (var alarm in alarms) {
      _checkAlarm(alarm, currentTime, currentDate);
    }
  }

  void _checkAlarm(AlarmModel alarm, String currentTime, String currentDate) {
    if (!alarm.isEnabled || alarm.isTriggeredToday) return;

    if (alarm.time == currentTime && currentDate == todayDate.value) {
      if (kDebugMode) {
        print(' Alarm match! Alarm ${alarm.id} should ring');
        print('   Time: ${alarm.time}');
      }
      triggerAlarm(alarm);
    }
  }

  String _formatTime(DateTime dateTime) {
    int hour = dateTime.hour;
    final minute = dateTime.minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'pm' : 'am';

    hour = hour % 12;
    if (hour == 0) hour = 12;

    return '$hour:$minute $period';
  }

  String _formatDate(DateTime dateTime) {
    final weekdays = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];

    final weekday = weekdays[dateTime.weekday % 7];
    final month = months[dateTime.month - 1];
    final day = dateTime.day;
    final year = dateTime.year;

    return '$weekday $day $month $year';
  }

  void triggerAlarm(AlarmModel alarm) {
    if (isAlarmPlaying.value) return;

    isAlarmPlaying.value = true;
    currentlyPlayingAlarm.value = alarm;

    final index = alarms.indexWhere((a) => a.id == alarm.id);
    if (index != -1) {
      alarms[index].isTriggeredToday = true;
      alarms.refresh();
    }

    _alarmStopTimer = Timer(const Duration(seconds: 30), () {
      stopAlarm();
    });
  }

  void showAlarmDialog(BuildContext context) {
    if (currentlyPlayingAlarm.value == null) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(
            ' ALARM! ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.alarm,
                size: 50,
                color: Colors.red,
              ),
              const SizedBox(height: 20),
              Text(
                'Alarm ${currentlyPlayingAlarm.value?.id}',
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 10),
              Text(
                'Time: ${currentlyPlayingAlarm.value?.time}',
                style: const TextStyle(fontSize: 16),
              ),
              Text(
                'Date: ${todayDate.value}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                stopAlarm();
              },
              child: const Text(
                'Stop',
                style: TextStyle(fontSize: 16),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                stopAlarm();
                if (currentlyPlayingAlarm.value != null) {
                  snoozeAlarm(currentlyPlayingAlarm.value!);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              child: const Text(
                'Snooze (5 min)',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        );
      },
    );
  }

  void stopAlarm() {
    isAlarmPlaying.value = false;
    currentlyPlayingAlarm.value = null;
    _alarmStopTimer?.cancel();

    if (kDebugMode) {
      print(' Alarm stopped');
    }
  }

  void snoozeAlarm(AlarmModel alarm) {
    if (kDebugMode) {
      print(' Alarm will ring again in 5 minutes');
    }

    _snoozeTimer?.cancel();
    _snoozeTimer = Timer(const Duration(minutes: 5), () {
      if (Get.isRegistered<AlarmController>() && !isAlarmPlaying.value) {
        triggerAlarm(alarm);
      }
    });
  }

  Future<void> addNewAlarm(String time) async {
    await AlarmStorageService.addAlarm(alarms, time);
    alarms.refresh();

    if (kDebugMode) {
      print(' New alarm added at $time');
    }
  }

  Future<void> updateAlarm(AlarmModel alarm, bool value) async {
    final updatedAlarm = alarm.copyWith(isEnabled: value);
    await AlarmStorageService.updateAlarm(alarms, alarm.id, updatedAlarm);
    alarms.refresh();
  }

  Future<void> deleteAlarm(AlarmModel alarm) async {
    await AlarmStorageService.deleteAlarm(alarms, alarm.id);
    alarms.refresh();

    if (kDebugMode) {
      print('️ Alarm ${alarm.id} deleted');
    }
  }

  void showDeleteConfirmation(BuildContext context, AlarmModel alarm) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Alarm'),
          content: Text('Are you sure you want to delete Alarm ${alarm.id}?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                deleteAlarm(alarm);
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  void resetForNewDay() {
    final now = DateTime.now();
    final newDate = _formatDate(now);

    if (newDate != todayDate.value) {
      todayDate.value = newDate;
      for (var alarm in alarms) {
        alarm.isTriggeredToday = false;
      }
      alarms.refresh();
    }
  }

  void showAddAlarmDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AddAlarmDialog(
        onAddAlarm: (time) => addNewAlarm(time),
      ),
    );
  }
}