import 'dart:math';

class OtpService {
  static String? _generatedOtp;
  static DateTime? _otpGeneratedAt;

  // ⏱ OTP validity duration (5 minutes)
  static const int otpValidityInSeconds = 300;

  static String generateOtp() {
    final random = Random();
    _generatedOtp = (100000 + random.nextInt(900000)).toString();
    _otpGeneratedAt = DateTime.now();
    return _generatedOtp!;
  }

  static bool verifyOtp(String enteredOtp) {
    if (_generatedOtp == null || _otpGeneratedAt == null) {
      return false;
    }

    final elapsedSeconds =
        DateTime.now().difference(_otpGeneratedAt!).inSeconds;

    if (elapsedSeconds > otpValidityInSeconds) {
      return false; // ❌ OTP expired
    }

    return enteredOtp == _generatedOtp; // ✅ OTP valid
  }
}
