class AppointmentModel {
  final String appointmentId;
  final String username;
  final String date;
  final String serviceId;
  final String image;
  final String time;
  final String status;
  final String userId;

  AppointmentModel({
    required this.appointmentId,
    required this.username,
    required this.date,
    required this.serviceId,
    required this.image,
    required this.time,
    required this.status,
    required this.userId,
  });

  // Convert from Map to Appointment
  factory AppointmentModel.fromMap(Map<String, dynamic> map) {
    return AppointmentModel(
      appointmentId: map['appointmentId'] ?? '',
      username: map['name'] ?? '',
      date: map['date'] ?? '',
      time: map['time'] ?? '',
      serviceId: map['service_id'] ?? '',
      image: map['image'] ?? '',
      status: map['status'] ?? 'pending',
      userId: map['userId'] ?? '',
    );
  }

  // Convert from Appointment to Map
  Map<String, dynamic> toMap() {
    return {
      'appointmentId': appointmentId,
      'name': username,
      'date': date,
      'time': time,
      'service_id': serviceId,
      'image': image,
      'status': status,
      'userId': userId,
    };
  }
}