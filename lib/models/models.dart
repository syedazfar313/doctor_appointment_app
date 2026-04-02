class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String qualification;
  final double rating;
  final int reviews;
  final int experience;
  final String patients;
  final String location;
  final String imageUrl;
  final String about;
  final bool isAvailable;
  final String consultationFee;

  const Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.qualification,
    required this.rating,
    required this.reviews,
    required this.experience,
    required this.patients,
    required this.location,
    required this.imageUrl,
    required this.about,
    this.isAvailable = true,
    this.consultationFee = '\$50',
  });
}

class Appointment {
  final String id;
  final Doctor doctor;
  final DateTime date;
  final String time;
  final String type;
  final String location;
  final AppointmentStatus status;

  const Appointment({
    required this.id,
    required this.doctor,
    required this.date,
    required this.time,
    required this.type,
    required this.location,
    required this.status,
  });
}

enum AppointmentStatus { upcoming, completed, cancelled, rescheduled }

class TimeSlot {
  final String time;
  bool isSelected;
  final bool isAvailable;

  TimeSlot({
    required this.time,
    this.isSelected = false,
    this.isAvailable = true,
  });
}

class DoctorCategory {
  final String name;
  final String icon;
  final int count;

  const DoctorCategory({
    required this.name,
    required this.icon,
    required this.count,
  });
}

class Message {
  final String id;
  final String senderName;
  final String lastMessage;
  final String time;
  final int unreadCount;
  final bool isDoctor;

  const Message({
    required this.id,
    required this.senderName,
    required this.lastMessage,
    required this.time,
    required this.unreadCount,
    this.isDoctor = true,
  });
}

class ChatMessage {
  final String text;
  final bool isMe;
  final DateTime time;

  const ChatMessage({
    required this.text,
    required this.isMe,
    required this.time,
  });
}

class Notification {
  final String id;
  final String title;
  final String body;
  final String time;
  final bool isRead;
  final NotificationType type;

  const Notification({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    this.isRead = false,
    this.type = NotificationType.reminder,
  });
}

enum NotificationType { reminder, alert, message }
