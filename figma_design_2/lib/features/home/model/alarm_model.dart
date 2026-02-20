
class AlarmModel {
  final int id;
  String time;
  bool isEnabled;
  bool isTriggeredToday;

  AlarmModel({
    required this.id,
    required this.time,
    required this.isEnabled,
    this.isTriggeredToday = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'time': time,
      'isEnabled': isEnabled,
    };
  }

  factory AlarmModel.fromJson(Map<String, dynamic> json) {
    return AlarmModel(
      id: json['id'],
      time: json['time'],
      isEnabled: json['isEnabled'],
    );
  }

  AlarmModel copyWith({
    int? id,
    String? time,
    bool? isEnabled,
    bool? isTriggeredToday,
  }) {
    return AlarmModel(
      id: id ?? this.id,
      time: time ?? this.time,
      isEnabled: isEnabled ?? this.isEnabled,
      isTriggeredToday: isTriggeredToday ?? this.isTriggeredToday,
    );
  }
}