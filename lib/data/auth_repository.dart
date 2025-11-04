import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

class AuthRepository {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  // ✅ Only base URL — not the full path
  static const String baseUrl = "http://169.254.180.125:3000";

  /// Send OTP using Firebase Authentication
  Future<void> sendOtp(String phoneNumber) async {
    if (!phoneNumber.startsWith('+')) {
      phoneNumber = '+91$phoneNumber';
    }

    print("📤 Sending OTP to $phoneNumber");

    await _firebaseAuth.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        print("✅ Auto verification completed");
        await _firebaseAuth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        print("❌ Verification failed: ${e.message}");
        throw Exception(e.message ?? "OTP verification failed");
      },
      codeSent: (String verificationId, int? resendToken) async {
        print("📨 OTP sent successfully!");
        await _storage.write(key: 'verificationId', value: verificationId);
      },
      codeAutoRetrievalTimeout: (String verificationId) async {
        print("⌛ Auto retrieval timeout");
        await _storage.write(key: 'verificationId', value: verificationId);
      },
    );
  }

  /// Verify OTP and authenticate with backend
  Future<bool> verifyOtp(String otp) async {
    final verificationId = await _storage.read(key: 'verificationId');
    if (verificationId == null) throw Exception("No verification ID found — please resend OTP");

    print("🔐 Verifying OTP...");

    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: otp,
    );

    final userCredential = await _firebaseAuth.signInWithCredential(credential);
    final idToken = await userCredential.user?.getIdToken();
    print("🔥 Firebase ID Token: $idToken");

    if (idToken == null) throw Exception("Failed to get Firebase ID Token");

    print("✅ Firebase sign-in successful. Sending token to backend...");

    // ✅ Correct endpoint now
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'idToken': idToken}),
    );

    print("🌐 Backend response: ${response.body}");

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      await _storage.write(key: 'sessionToken', value: data['sessionToken']);
      await _storage.write(key: 'expiresAt', value: data['expiresAt']);
      print("🟢 Session saved successfully!");
      return true;
    } else {
      throw Exception(data['message'] ?? 'Login failed');
    }
  }

  Future<bool> isLoggedIn() async {
    final token = await _storage.read(key: 'sessionToken');
    return token != null;
  }

  Future<void> logout() async {
    await _firebaseAuth.signOut();
    await _storage.deleteAll();
    print("👋 User logged out successfully");
  }
}
