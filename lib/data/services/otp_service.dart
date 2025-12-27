class OtpService {
  String generateOtp() {
    // Generate a 6-digit OTP
    final random = DateTime.now().millisecondsSinceEpoch;
    final otp = (random % 900000 + 100000).toString();
    return otp;
  }

  bool validateOtp(String enteredOtp, String correctOtp) {
    return enteredOtp.trim() == correctOtp.trim();
  }
}

