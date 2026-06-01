import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';
import 'verification_failed_screen.dart';
import 'verification_select_screen.dart';
import 'verification_success_screen.dart';

class VerificationScreen extends StatefulWidget {
  final VerificationMethod method;

  const VerificationScreen({super.key, required this.method});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());

  bool get _isEmail => widget.method == VerificationMethod.email;

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    for (final f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 60),
              Text(
                'SÓTANO',
                style: GoogleFonts.ebGaramond(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: AppColors.starkWhite,
                ),
              ),
              const SizedBox(height: 48),
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  border:
                      Border.all(color: AppColors.outlineVariant, width: 1),
                ),
                child: Icon(
                  _isEmail ? Icons.mail_outline : Icons.sms_outlined,
                  color: AppColors.onSurface,
                  size: 22,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                _isEmail
                    ? 'CONFIRMA TU IDENTIDAD\nEN EL SÓTANO'
                    : 'CONFIRMA TU IDENTIDAD\nPOR SMS',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.0,
                  color: AppColors.onSurface,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _isEmail
                    ? 'Hemos enviado un código de acceso a tu archivo personal'
                    : 'Hemos enviado un código de 6 dígitos a tu teléfono móvil',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 14,
                  color: AppColors.onSurfaceVariant,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 40),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(
                  6,
                  (i) => _OtpBox(
                    controller: _controllers[i],
                    focusNode: _focusNodes[i],
                    onChanged: (val) {
                      if (val.isNotEmpty && i < 5) {
                        _focusNodes[i + 1].requestFocus();
                      } else if (val.isEmpty && i > 0) {
                        _focusNodes[i - 1].requestFocus();
                      }
                    },
                  ),
                ),
              ),
              const Spacer(),
              SotanoButton(
                label: 'VERIFICAR',
                hasArrow: true,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const VerificationSuccessScreen()),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const VerificationFailedScreen()),
                  ),
                  child: Text(
                    'Código incorrecto (demo)',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: AppColors.outline,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: GestureDetector(
                  onTap: () {},
                  child: Text(
                    'Reenviar código',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13,
                      color: AppColors.onSurfaceVariant,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.outlineVariant,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 36),
            ],
          ),
        ),
      ),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  const _OtpBox({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 44,
      height: 52,
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        maxLength: 1,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: GoogleFonts.jetBrainsMono(
          fontSize: 22,
          color: AppColors.starkWhite,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: OutlineInputBorder(borderRadius: BorderRadius.zero),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.outlineVariant),
            borderRadius: BorderRadius.zero,
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.starkWhite, width: 1),
            borderRadius: BorderRadius.zero,
          ),
          contentPadding: EdgeInsets.zero,
          filled: true,
          fillColor: AppColors.surfaceContainerLow,
        ),
        onChanged: onChanged,
      ),
    );
  }
}
