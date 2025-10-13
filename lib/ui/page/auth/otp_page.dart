import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/auth_provider.dart';

class OtpPage extends StatefulWidget {
  final String phone;
  const OtpPage({super.key, required this.phone});

  @override
  State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  final _code = TextEditingController();
  bool _loading = false;
  int _seconds = 30;
  Timer? _timer;

  @override
  void initState() { super.initState(); _startTimer(); }
  void _startTimer() {
    _seconds = 30;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_seconds == 0) { t.cancel(); } else { setState(() => _seconds--); }
    });
  }
  @override
  void dispose() { _timer?.cancel(); _code.dispose(); super.dispose(); }

  Future<void> _verify() async {
    if (_code.text.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter 4-digit OTP')));
      return;
    }
    setState(() => _loading = true);
    final ok = await context.read<AuthProvider>().verify(_code.text);
    if (!mounted) return;
    setState(() => _loading = false);

    final msg = context.read<AuthProvider>().lastMessage ?? (ok ? 'Verified' : 'Invalid OTP');
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    if (ok) Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false);
  }

  Future<void> _resend() async {
    if (_seconds > 0) return;
    setState(() => _loading = true);
    final provider = context.read<AuthProvider>();
    final ok = await provider.sendOtp(widget.phone);
    if (!mounted) return;
    setState(() => _loading = false);

    final msg = provider.lastMessage ?? (ok ? 'OTP re-sent' : 'Failed to resend');
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    if (ok) _startTimer();
  }

  @override
  Widget build(BuildContext context) {
    final verId = context.watch<AuthProvider>().verificationId;
    return Scaffold(
      appBar: AppBar(title: const Text('Enter OTP')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Code sent to ${widget.phone}'),
                if (verId == null) const SizedBox(height: 8),
                if (verId == null)
                  const Text('Waiting for verification ID from server...', style: TextStyle(color: Colors.red)),
                const SizedBox(height: 16),
                TextField(
                  controller: _code,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  decoration: const InputDecoration(labelText: '4-digit code', counterText: ''),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _loading || verId == null ? null : _verify,
                    child: _loading
                        ? const SizedBox(height:18,width:18,child:CircularProgressIndicator(strokeWidth:2))
                        : const Text('Verify & Continue'),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: _seconds == 0 ? _resend : null,
                  child: Text(_seconds == 0 ? 'Resend OTP' : 'Resend in $_seconds s'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
