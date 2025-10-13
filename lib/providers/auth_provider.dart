import 'package:flutter/foundation.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _svc;
  AuthProvider(this._svc);

  String? _phone;
  String? _verificationId;
  String? _lastMessage;

  String? get lastMessage => _lastMessage;
  String? get verificationId => _verificationId;
  String? get currentPhone => _phone;

  Future<bool> sendOtp(String phoneNumber) async {
    _phone = phoneNumber;
    final r = await _svc.sendOtp(phoneNumber: phoneNumber);
    _verificationId = r.verificationId;    // may be null if 429/failed
    _lastMessage = r.message;
    notifyListeners();
    return r.success && _verificationId != null;
  }

  Future<bool> verify(String code) async {
    if (_phone == null || _verificationId == null) {
      _lastMessage = 'No verification ID. Please request OTP again.';
      notifyListeners();
      return false;
    }
    final r = await _svc.verifyOtp(
      phoneNumber: _phone!,
      verificationId: _verificationId!,
      code: code,
    );
    _lastMessage = r.message;
    notifyListeners();
    return r.success;
  }

  Future<void> logout() => _svc.logout();
  Future<bool> isLoggedIn() => _svc.isLoggedIn();
}
