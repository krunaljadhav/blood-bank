import 'dart:async';
import 'package:flutter/material.dart';
import '../core/app_routes.dart';
import '../services/otp_service.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final TextEditingController otpController = TextEditingController();
  
  // Timer Logic Variables
  Timer? _timer;
  int _start = 30; // 30-second countdown
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    otpController.dispose();
    super.dispose();
  }

  void startTimer() {
    setState(() {
      _canResend = false;
      _start = 30;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          _canResend = true;
          timer.cancel();
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }

  void handleResend() {
    if (!_canResend) return;

    // 1. Generate new OTP
    final newOtp = OtpService.generateOtp();

    // 2. Show the new OTP in the Top SnackBar (matching Login Screen logic)
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '🔑 New Demo OTP: $newOtp',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0D47A1),
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).size.height - 140,
          left: 20,
          right: 20,
        ),
        duration: const Duration(seconds: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );

    // 3. Restart the countdown
    startTimer();
  }

  void verifyOtp() {
    final enteredOtp = otpController.text.trim();

    if (OtpService.verifyOtp(enteredOtp)) {
      Navigator.pushReplacementNamed(context, AppRoutes.userType);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Incorrect OTP. Please check the code.'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🟦 TOP SECURITY HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(24, 70, 24, 40),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF0D47A1), Color(0xFF1976D2)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(36),
                  bottomRight: Radius.circular(36),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Verification',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Verify your identity to access the RaktSetu system securely.',
                    style: TextStyle(fontSize: 15, color: Colors.white70, height: 1.4),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 🔢 OTP INPUT CARD
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Enter 4-Digit OTP',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF263238)),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'A one-time password has been sent to your mobile number.',
                      style: TextStyle(fontSize: 14, color: Colors.blueGrey, height: 1.3),
                    ),
                    const SizedBox(height: 30),

                    TextField(
                      controller: otpController,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 10),
                      decoration: InputDecoration(
                        hintText: '0000',
                        hintStyle: TextStyle(color: Colors.grey.shade300, letterSpacing: 10),
                        filled: true,
                        fillColor: const Color(0xFFF1F5F9),
                        prefixIcon: const Icon(Icons.security, color: Color(0xFF1976D2)),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      ),
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D47A1),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: verifyOtp,
                        child: const Text('VERIFY & PROCEED', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // 🔄 FUNCTIONAL RESEND SECTION
            _canResend
                ? TextButton(
                    onPressed: handleResend,
                    child: const Text(
                      'Resend Code',
                      style: TextStyle(color: Color(0xFF1976D2), fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                  )
                : Text(
                    'Resend code in $_start seconds',
                    style: const TextStyle(color: Colors.blueGrey, fontSize: 14),
                  ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}