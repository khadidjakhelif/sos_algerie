

class EmergencyModel {
  final String id;
  final DateTime timestamp;
  final String type;
  final String location;
  final String status;

  EmergencyModel({
    required this.id,
    required this.timestamp,
    required this.type,
    required this.location,
    required this.status,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'timestamp': timestamp.toIso8601String(),
      'type': type,
      'location': location,
      'status': status,
    };
  }

  factory EmergencyModel.fromJson(Map<String, dynamic> json) {
    return EmergencyModel(
      id: json['id'],
      timestamp: DateTime.parse(json['timestamp']),
      type: json['type'],
      location: json['location'],
      status: json['status'],
    );
  }
}