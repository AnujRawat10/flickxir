import 'package:shared_preferences/shared_preferences.dart';
import 'api_client.dart';

class SendOtpResult {
  final bool success;
  final String message;
  final String? verificationId;
  SendOtpResult({required this.success, required this.message, this.verificationId});
}

class VerifyOtpResult {
  final bool success;
  final String message;
  final String? token;
  final String? refreshToken;
  VerifyOtpResult({required this.success, required this.message, this.token, this.refreshToken});
}

class AuthService {
  final ApiClient api;
  AuthService(this.api);

  // POST /api/auth/send-otp  { phoneNumber }
  Future<SendOtpResult> sendOtp({required String phoneNumber}) async {
  try {
    final json = await api.postJson(
      '/api/auth/send-otp',
      body: {'phoneNumber': phoneNumber},
    );

    // Accept common alternatives + nested placements
    String? extractVerificationId(Map<String, dynamic> m) {
      // top-level
      final v1 = m['verificationId'] ?? m['verification_id'] ?? m['requestId'] ?? m['sid'];
      if (v1 != null) return v1.toString();
      // nested: data.*
      final d = m['data'];
      if (d is Map) {
        final v2 = d['verificationId'] ?? d['verification_id'] ?? d['requestId'] ?? d['sid'];
        if (v2 != null) return v2.toString();
      }
      return null;
    }

    final verificationId = extractVerificationId(json);
    final success = json['success'] == true;
    final message = (json['message'] ?? (success ? 'OTP sent' : 'Failed')).toString();

    return SendOtpResult(
      success: success,
      message: message,
      verificationId: verificationId,
    );
  } on ApiException catch (e) {
    return SendOtpResult(success: false, message: e.message, verificationId: null);
  } catch (e) {
    return SendOtpResult(success: false, message: 'Unexpected error: $e');
  }
}

  // POST /api/auth/verify-otp  { phoneNumber, verificationId, code }
  Future<VerifyOtpResult> verifyOtp({
    required String phoneNumber,
    required String verificationId,
    required String code,
  }) async {
    try {
      final json = await api.postJson(
        '/api/auth/verify-otp',
        body: {'phoneNumber': phoneNumber, 'verificationId': verificationId, 'code': code},
      );

      final data = (json['data'] is Map) ? json['data'] as Map : null;
      final token = (json['token'] ?? data?['token'])?.toString();
      final refresh = (json['refreshToken'] ?? data?['refreshToken'])?.toString();

      if (json['success'] == true) {
        final p = await SharedPreferences.getInstance();
        await p.setBool('logged_in', true);
        await p.setString('phone', phoneNumber);
        if (token != null) await p.setString('auth_token', token);
        if (refresh != null) await p.setString('refresh_token', refresh);
      }

      return VerifyOtpResult(
        success: json['success'] == true,
        message: (json['message'] ?? (json['success'] == true ? 'Verified' : 'Failed')).toString(),
        token: token,
        refreshToken: refresh,
      );
    } on ApiException catch (e) {
      return VerifyOtpResult(success: false, message: e.message);
    } catch (e) {
      return VerifyOtpResult(success: false, message: 'Unexpected error: $e');
    }
  }

  Future<void> logout() async {
    final p = await SharedPreferences.getInstance();
    await p.remove('logged_in');
    await p.remove('phone');
    await p.remove('auth_token');
    await p.remove('refresh_token');
  }

  Future<bool> isLoggedIn() async =>
      (await SharedPreferences.getInstance()).getBool('logged_in') ?? false;
}
