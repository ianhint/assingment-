import 'package:flutter/material.dart';

class EnhancedAlarmCard extends StatelessWidget {
  final int id;
  final String time;
  final String date;
  final bool value;
  final Function(bool) onChanged;
  final VoidCallback onDelete;
  final VoidCallback? onEdit;
  final bool isPlaying;

  const EnhancedAlarmCard({
    super.key,
    required this.id,
    required this.time,
    required this.date,
    required this.value,
    required this.onChanged,
    required this.onDelete,
    this.onEdit,
    this.isPlaying = false,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: isPlaying
            ? Colors.red.withValues(alpha: .2)
            : const Color(0xff242424),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: isPlaying
              ? Colors.red
              : value
              ? const Color(0xff5200FF).withValues(alpha: .3)
              : Colors.transparent,
          width: isPlaying ? 2 : 1,
        ),
        boxShadow: isPlaying
            ? [
          BoxShadow(
            color: Colors.red.withValues(alpha: .3),
            blurRadius: 10,
            spreadRadius: 2,
          )
        ]
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Row(
            children: [

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 300),
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: isPlaying ? Colors.red : Colors.white,
                    ),
                    child: Text(time),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    date,
                    style: TextStyle(
                      fontSize: 14,
                      color: isPlaying
                          ? Colors.red.withValues(alpha: .8)
                          : Colors.white.withValues(alpha: .7),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // Right side - Action buttons
          Row(
            children: [
              // Edit button (optional)
              if (onEdit != null)
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: .1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Icon(
                      Icons.edit_outlined,
                      color: Colors.blue,
                      size: 20,
                    ),
                  ),
                  onPressed: onEdit,
                  tooltip: 'Edit Alarm',
                ),

              // Delete button
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: .1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                    size: 20,
                  ),
                ),
                onPressed: onDelete,
                tooltip: 'Delete Alarm',
              ),

              const SizedBox(width: 5),

              // Switch
              Transform.scale(
                scale: 0.9,
                child: Switch(
                  value: value,
                  onChanged: isPlaying ? null : onChanged, // Disable when playing
                  activeColor: const Color(0xff5200FF),
                  activeTrackColor: const Color(0xff5200FF).withValues(alpha: .3),
                  inactiveThumbColor: Colors.grey,
                  inactiveTrackColor: Colors.grey.withValues(alpha: .3),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}