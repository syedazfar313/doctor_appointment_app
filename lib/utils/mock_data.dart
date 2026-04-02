import '../models/models.dart';

class MockData {
  static const List<Doctor> doctors = [
    Doctor(
      id: '1',
      name: 'Dr. Ayesha Raza',
      specialty: 'Cardiologist',
      qualification: 'Shaukat Khanum Hospital, MBBS, FCPS',
      rating: 4.8,
      reviews: 320,
      experience: 8,
      patients: '1.08K',
      location: 'Lahore',
      imageUrl: '',
      about:
          'Dr. Ayesha Raza is a highly skilled Cardiologist with over 8 years of experience. She has served at Shaukat Khanum Hospital and treated thousands of patients with dedication and expertise.',
      consultationFee: 'Rs. 2000',
    ),
    Doctor(
      id: '2',
      name: 'Dr. Usman Tariq',
      specialty: 'Neurologist',
      qualification: 'Aga Khan Hospital, MBBS, MD',
      rating: 4.9,
      reviews: 512,
      experience: 12,
      patients: '2.7K',
      location: 'Karachi',
      imageUrl: '',
      about:
          'Dr. Usman Tariq is a board-certified Neurologist at Aga Khan University Hospital with expertise in treating complex neurological disorders. He is renowned for his patient-centered approach.',
      consultationFee: 'Rs. 3000',
    ),
    Doctor(
      id: '3',
      name: 'Dr. Sana Malik',
      specialty: 'Medicine Specialist',
      qualification: 'PIMS Hospital, MBBS',
      rating: 4.7,
      reviews: 198,
      experience: 8,
      patients: '1.08K',
      location: 'Islamabad',
      imageUrl: '',
      about:
          'Dr. Sana Malik specializes in general medicine at PIMS Hospital with a focus on preventive care and chronic disease management.',
      consultationFee: 'Rs. 1500',
    ),
    Doctor(
      id: '4',
      name: 'Dr. Fatima Noor',
      specialty: 'Pediatrician',
      qualification: 'Children Hospital, MBBS, DCH',
      rating: 4.9,
      reviews: 441,
      experience: 10,
      patients: '3.08K',
      location: 'Lahore',
      imageUrl: '',
      about:
          'Dr. Fatima Noor is a compassionate pediatrician at The Children\'s Hospital Lahore dedicated to the health and wellbeing of children from infancy through adolescence.',
      consultationFee: 'Rs. 1800',
    ),
    Doctor(
      id: '5',
      name: 'Dr. Zara Hussain',
      specialty: 'Psychiatrist',
      qualification: 'Fountain House, MBBS, MRCPsych',
      rating: 4.6,
      reviews: 267,
      experience: 5,
      patients: '2.7K',
      location: 'Lahore',
      imageUrl: '',
      about:
          'Dr. Zara Hussain is a respected psychiatrist with expertise in anxiety, depression, and other mental health conditions. She works at Fountain House Lahore.',
      consultationFee: 'Rs. 2500',
    ),
    Doctor(
      id: '6',
      name: 'Dr. Bilal Ahmed',
      specialty: 'Orthopedic',
      qualification: 'Jinnah Hospital, MBBS, FRCS',
      rating: 4.8,
      reviews: 389,
      experience: 15,
      patients: '2.1K',
      location: 'Karachi',
      imageUrl: '',
      about:
          'Dr. Bilal Ahmed is a highly experienced orthopedic surgeon at Jinnah Hospital Karachi specializing in joint replacement and sports medicine.',
      consultationFee: 'Rs. 3500',
    ),
    Doctor(
      id: '7',
      name: 'Dr. Hassan Qureshi',
      specialty: 'Dermatologist',
      qualification: 'Mayo Hospital, MBBS, DDVL',
      rating: 4.7,
      reviews: 290,
      experience: 7,
      patients: '1.5K',
      location: 'Lahore',
      imageUrl: '',
      about:
          'Dr. Hassan Qureshi is a skilled Dermatologist at Mayo Hospital Lahore with expertise in skin diseases, cosmetic dermatology, and laser treatments.',
      consultationFee: 'Rs. 2000',
    ),
    Doctor(
      id: '8',
      name: 'Dr. Mariam Khalid',
      specialty: 'Gynecologist',
      qualification: 'Lady Aitchison Hospital, MBBS, FCPS',
      rating: 4.9,
      reviews: 560,
      experience: 11,
      patients: '4.2K',
      location: 'Lahore',
      imageUrl: '',
      about:
          'Dr. Mariam Khalid is a leading Gynecologist at Lady Aitchison Hospital with over 11 years of experience in women\'s health and obstetrics.',
      consultationFee: 'Rs. 2500',
    ),
    Doctor(
      id: '9',
      name: 'Dr. Imran Sheikh',
      specialty: 'Cardiologist',
      qualification: 'National Institute of Cardiovascular Diseases, MBBS, FACC',
      rating: 4.8,
      reviews: 430,
      experience: 14,
      patients: '3.5K',
      location: 'Karachi',
      imageUrl: '',
      about:
          'Dr. Imran Sheikh is a senior Cardiologist at NICVD Karachi with 14 years of experience in interventional cardiology and heart disease management.',
      consultationFee: 'Rs. 4000',
    ),
    Doctor(
      id: '10',
      name: 'Dr. Nadia Baig',
      specialty: 'Neurologist',
      qualification: 'Rawalpindi Medical University, MBBS, MRCP',
      rating: 4.6,
      reviews: 180,
      experience: 6,
      patients: '980',
      location: 'Rawalpindi',
      imageUrl: '',
      about:
          'Dr. Nadia Baig is a dedicated Neurologist at Rawalpindi Medical University Hospital specializing in stroke management and epilepsy treatment.',
      consultationFee: 'Rs. 1500',
    ),
    Doctor(
      id: '11',
      name: 'Dr. Sara Baig',
      specialty: 'Neurologist',
      qualification: 'Islamabad Medical University, MBBS, MRCP',
      rating: 4.6,
      reviews: 180,
      experience: 6,
      patients: '980',
      location: 'Gilgit',
      imageUrl: '',
      about:
          'Dr. Sara Baig is a dedicated Neurologist at Rawalpindi Medical University Hospital specializing in stroke management and epilepsy treatment.',
      consultationFee: 'Rs. 1500',
    ),
  ];

  static List<DoctorCategory> get categories => [
        const DoctorCategory(name: 'Cardiologist', icon: '❤️', count: 12),
        const DoctorCategory(name: 'Neurologist', icon: '🧠', count: 8),
        const DoctorCategory(name: 'Pediatrician', icon: '👶', count: 15),
        const DoctorCategory(name: 'Psychiatrist', icon: '🧬', count: 6),
        const DoctorCategory(name: 'Gynecologist', icon: '🏥', count: 10),
        const DoctorCategory(name: 'Orthopedic', icon: '🦴', count: 9),
        const DoctorCategory(name: 'Dermatologist', icon: '🩺', count: 7),
      ];

  static List<Appointment> get appointments => [
        Appointment(
          id: 'a1',
          doctor: doctors[0],
          date: DateTime(2024, 8, 3),
          time: '2:20 PM',
          type: 'Checkup',
          location: 'Shaukat Khanum, Lahore',
          status: AppointmentStatus.upcoming,
        ),
        Appointment(
          id: 'a2',
          doctor: doctors[1],
          date: DateTime(2024, 6, 14),
          time: '3:20 PM',
          type: 'Consultation',
          location: 'Aga Khan Hospital, Karachi',
          status: AppointmentStatus.completed,
        ),
        Appointment(
          id: 'a3',
          doctor: doctors[2],
          date: DateTime(2024, 5, 21),
          time: '11:00 AM',
          type: 'Follow-up',
          location: 'PIMS Hospital, Islamabad',
          status: AppointmentStatus.cancelled,
        ),
        Appointment(
          id: 'a4',
          doctor: doctors[3],
          date: DateTime(2024, 7, 10),
          time: '10:00 AM',
          type: 'Checkup',
          location: 'Children Hospital, Lahore',
          status: AppointmentStatus.completed,
        ),
      ];

  static List<Message> get messages => [
        const Message(
          id: 'm1',
          senderName: 'Dr. Ayesha Raza',
          lastMessage: 'Aap ki report dekh li, sab theek hai.',
          time: '10:07',
          unreadCount: 2,
        ),
        const Message(
          id: 'm2',
          senderName: 'Dr. Usman Tariq',
          lastMessage: 'Please apni dawai waqt par lein.',
          time: '09:31',
          unreadCount: 0,
        ),
        const Message(
          id: 'm3',
          senderName: 'Dr. Fatima Noor',
          lastMessage: 'Kal appointment confirm hai.',
          time: '08:45',
          unreadCount: 1,
        ),
        const Message(
          id: 'm4',
          senderName: 'Dr. Bilal Ahmed',
          lastMessage: 'X-ray results normal hain.',
          time: 'Yesterday',
          unreadCount: 0,
        ),
        const Message(
          id: 'm5',
          senderName: 'Dr. Mariam Khalid',
          lastMessage: 'Kal 10 baje milna hai.',
          time: 'Yesterday',
          unreadCount: 0,
        ),
      ];

  static List<ChatMessage> get chatMessages => [
        ChatMessage(
          text: 'Assalam o Alaikum Doctor sahab, kya haal hai?',
          isMe: false,
          time: DateTime.now().subtract(const Duration(minutes: 30)),
        ),
        ChatMessage(
          text: 'Walaikum Assalam! Main theek hoon, shukriya. Aap batayein, kya takleef hai?',
          isMe: true,
          time: DateTime.now().subtract(const Duration(minutes: 28)),
        ),
        ChatMessage(
          text: 'Doctor sahab, mujhe last 3 din se sar mein dard ho raha hai aur neend bhi nahi aa rahi.',
          isMe: false,
          time: DateTime.now().subtract(const Duration(minutes: 25)),
        ),
        ChatMessage(
          text: 'Theek hai, aap ghabrayein nahi. Pehle blood pressure check karwayein aur paani zyada piyein. Main aapko kal clinic mein dekhunga.',
          isMe: true,
          time: DateTime.now().subtract(const Duration(minutes: 20)),
        ),
        ChatMessage(
          text: 'Jazak Allah Doctor sahab. Kal zaroor aaunga.',
          isMe: false,
          time: DateTime.now().subtract(const Duration(minutes: 15)),
        ),
      ];

  static List<Notification> get notifications => [
        const Notification(
          id: 'n1',
          title: 'Appointment Reminder',
          body: 'Dr. Ayesha Raza ke saath aapka appointment kal subah 10 baje hai. Waqt par aa jayein.',
          time: '5 mins pehle',
          type: NotificationType.reminder,
        ),
        const Notification(
          id: 'n2',
          title: 'Dr. Usman Tariq ka Message',
          body: 'Apni MRI report le kar clinic aa jayein. Test results ready hain.',
          time: '1 ghanta pehle',
          type: NotificationType.message,
        ),
        const Notification(
          id: 'n3',
          title: 'Dawai Reminder',
          body: 'Aapki Panadol aur Brufen lene ka waqt ho gaya hai. Khana kha kar dawa lein.',
          time: '3 ghante pehle',
          isRead: true,
          type: NotificationType.reminder,
        ),
        const Notification(
          id: 'n4',
          title: 'Dr. Fatima Noor ka Message',
          body: 'Bacha theek lag raha hai. Agli hafta follow-up ke liye aa jayein.',
          time: 'Kal',
          isRead: true,
          type: NotificationType.message,
        ),
      ];

  static List<List<TimeSlot>> get timeSlots => [
        // Morning - Subah
        [
          TimeSlot(time: '09:00 AM'),
          TimeSlot(time: '09:30 AM'),
          TimeSlot(time: '10:00 AM'),
          TimeSlot(time: '10:30 AM', isAvailable: false),
          TimeSlot(time: '11:00 AM'),
          TimeSlot(time: '11:30 AM'),
        ],
        // Afternoon - Dopahar
        [
          TimeSlot(time: '02:00 PM'),
          TimeSlot(time: '02:30 PM'),
          TimeSlot(time: '03:00 PM', isAvailable: false),
          TimeSlot(time: '03:30 PM'),
        ],
        // Evening - Shaam
        [
          TimeSlot(time: '05:00 PM'),
          TimeSlot(time: '05:30 PM'),
          TimeSlot(time: '06:00 PM'),
          TimeSlot(time: '06:30 PM', isAvailable: false),
          TimeSlot(time: '07:00 PM'),
        ],
      ];

  // Pakistan ke major cities
  static const List<String> pakistaniCities = [
    'Lahore',
    'Karachi',
    'Islamabad',
    'Rawalpindi',
    'Faisalabad',
    'Multan',
    'Peshawar',
    'Quetta',
    'Sialkot',
    'Gujranwala',
    'Hyderabad',
    'Abbottabad',
    'Gilgit Baltistan',
  ];
}