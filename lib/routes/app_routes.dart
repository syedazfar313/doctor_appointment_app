import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/login_screen.dart';
import '../screens/signup_screen.dart';
import '../screens/main_screen.dart';
import '../screens/home_screen.dart';
import '../screens/doctor_list_screen.dart';
import '../screens/doctor_detail_screen.dart';
import '../screens/appointment_booking_screen.dart';
import '../screens/my_appointments_screen.dart';
import '../screens/chat_screen.dart';
import '../screens/messages_screen.dart';
import '../screens/notifications_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/search_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String main = '/main';
  static const String home = '/home';
  static const String doctorList = '/doctor-list';
  static const String doctorDetail = '/doctor-detail';
  static const String appointmentBooking = '/appointment-booking';
  static const String myAppointments = '/my-appointments';
  static const String chat = '/chat';
  static const String messages = '/messages';
  static const String notifications = '/notifications';
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String search = '/search';

  static Map<String, WidgetBuilder> get routes => {
        splash: (_) => const SplashScreen(),
        onboarding: (_) => const OnboardingScreen(),
        login: (_) => const LoginScreen(),
        signup: (_) => const SignupScreen(),
        main: (_) => const MainScreen(),
        home: (_) => const HomeScreen(),
        doctorList: (_) => const DoctorListScreen(),
        myAppointments: (_) => const MyAppointmentsScreen(),
        messages: (_) => const MessagesScreen(),
        notifications: (_) => const NotificationsScreen(),
        profile: (_) => const ProfileScreen(),
        settings: (_) => const SettingsScreen(),
        search: (_) => const SearchScreen(),
      };

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case doctorDetail:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(
            DoctorDetailScreen(doctor: args['doctor']), settings);
      case appointmentBooking:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(
            AppointmentBookingScreen(doctor: args['doctor']), settings);
      case chat:
        final args = settings.arguments as Map<String, dynamic>;
        return _buildRoute(
            ChatScreen(
              doctorName: args['doctorName'],
              doctorSpecialty: args['doctorSpecialty'],
            ),
            settings);
      default:
        return null;
    }
  }

  static MaterialPageRoute _buildRoute(
      Widget page, RouteSettings routeSettings) {
    return MaterialPageRoute(
      builder: (_) => page,
      settings: routeSettings,
    );
  }
}