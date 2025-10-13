import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/validators.dart';
import '../../../providers/auth_provider.dart';
import 'otp_page.dart';

class PhonePage extends StatefulWidget {
  static const route = '/phone';
  const PhonePage({super.key});

  @override
  State<PhonePage> createState() => _PhonePageState();
}

class _PhonePageState extends State<PhonePage> {
  final _form = GlobalKey<FormState>();
  final _phone = TextEditingController();
  bool _loading = false;

  @override
  void dispose() { _phone.dispose(); super.dispose(); }

  Future<void> _submit() async {
  if (!_form.currentState!.validate()) return;
  setState(() => _loading = true);
  final provider = context.read<AuthProvider>();
  final ok = await provider.sendOtp(_phone.text.trim());
  if (!mounted) return;
  setState(() => _loading = false);

  final msg = provider.lastMessage ?? (ok ? 'OTP sent' : 'Failed');
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));

  final verId = provider.verificationId;
  // Navigate ONLY if we have a verificationId (needed for verify step)
  if (verId != null && verId.isNotEmpty) {
    Navigator.push(context, MaterialPageRoute(
      builder: (_) => OtpPage(phone: _phone.text.trim()),
    ));
  } else if (ok) {
    // Server said success but didn’t include the id.
    // This gives you a visible hint for debugging your API payload mapping.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Missing verificationId from server.')),
    );
  }
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login / Sign up')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _form,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextFormField(
                    controller: _phone,
                    validator: Validators.phone,
                    keyboardType: TextInputType.phone,
                    inputFormatters: Validators.digitsOnly(15),
                    decoration: const InputDecoration(
                      labelText: 'Phone number',
                      prefixIcon: Icon(Icons.phone_outlined),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _loading ? null : _submit,
                      child: _loading
                          ? const SizedBox(height:18,width:18,child:CircularProgressIndicator(strokeWidth:2))
                          : const Text('Send OTP'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
