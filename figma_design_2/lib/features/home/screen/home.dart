import 'package:figma_design_2/features/home/widgets/alarm_card.dart';
import 'package:figma_design_2/features/home/widgets/location_card.dart';
import 'package:flutter/material.dart';
import 'package:figma_design_2/features/home/service/alarm_controller.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AlarmController alarmController = Get.put(AlarmController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: const Color(0xff5200FF),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () => alarmController.showAddAlarmDialog(context),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xff0F0C29),
              Color(0xff082257),
              Color(0xff0B0024),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Selected Location",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 15),
                const LocationCard(),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Today's Alarms",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                    Obx(() => Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        alarmController.todayDate.value,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                        ),
                      ),
                    )),
                  ],
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: Obx(() => ListView.builder(
                    itemCount: alarmController.alarms.length,
                    itemBuilder: (context, index) {
                      final alarm = alarmController.alarms[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 15),
                        child: EnhancedAlarmCard(
                          id: alarm.id,
                          time: alarm.time,
                          date: alarmController.todayDate.value,
                          value: alarm.isEnabled,
                          onChanged: (value) => alarmController.updateAlarm(alarm, value),
                          onDelete: () => alarmController.showDeleteConfirmation(context, alarm),
                        ),
                      );
                    },
                  )),
                ),

                Obx(() {
                  if (alarmController.isAlarmPlaying.value) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      alarmController.showAlarmDialog(context);
                    });

                    return Container(
                      margin: const EdgeInsets.only(top: 20),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red, width: 2),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.alarm, color: Colors.red, size: 30),
                          const SizedBox(width: 10),
                          Text(
                            'Alarm ${alarmController.currentlyPlayingAlarm.value?.id ?? ''} Ringing',
                            style: const TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}