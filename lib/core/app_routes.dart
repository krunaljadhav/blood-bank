import 'package:flutter/material.dart';

// 🔐 Auth
import '../auth/splash_screen.dart';
import '../auth/login_screen.dart';
import '../auth/otp_screen.dart';

// 👤 User type
import '../core/user_type_screen.dart';

// 👤 Common user
import '../common_user/user_dashboard.dart';
import '../common_user/search_blood_bank.dart';
import '../common_user/blood_booking.dart';
import '../common_user/camp_registration.dart';
import '../common_user/donor_registration.dart';
import '../common_user/donor_report.dart';
import '../common_user/camp_status_history.dart';

// 🧑‍⚕️ Staff
import '../staff/staff_dashboard.dart';
import '../staff/update_blood_stock.dart';
import '../staff/camp_requests.dart';

class AppRoutes {
  // 🔹 Route names
  static const String splash = '/';
  static const String login = '/login';
  static const String otp = '/otp';
  static const String userType = '/user-type';

  static const String userDashboard = '/user-dashboard';
  static const String staffDashboard = '/staff-dashboard';

  // ✅ Camp Status route (USED BY USER DASHBOARD)
  static const String campStatusRoute = '/camp-status-history';

  // 🔹 Route map
  static final Map<String, WidgetBuilder> routes = {
    // Splash
    splash: (context) => SplashScreen(),

    // Auth
    login: (context) => LoginScreen(),
    otp: (context) => OtpScreen(),
    userType: (context) => UserTypeScreen(),

    // Dashboards
    userDashboard: (context) => UserDashboard(),
    staffDashboard: (context) => StaffDashboard(),

    // User features
    '/search-blood-bank': (context) => SearchBloodBank(),
    '/blood-booking': (context) => BloodBooking(),
    '/camp-registration': (context) => CampRegistration(),
    '/donor-registration': (context) => DonorRegistration(),
    '/donor-report': (context) => DonorReport(),

    // ✅ USER: Camp Status
    campStatusRoute: (context) => CampStatusHistory(),

    // Staff features
    '/update-blood-stock': (context) => UpdateBloodStock(),
    '/camp-requests': (context) => CampRequests(),
  };
}
