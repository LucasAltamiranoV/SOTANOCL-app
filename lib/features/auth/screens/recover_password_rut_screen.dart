import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';
import 'reset_password_screen.dart';

class RecoverPasswordRutScreen extends StatelessWidget {
  const RecoverPasswordRutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Atmospheric grid background
          Positioned.fill(
            child: Opacity(
              opacity: 0.05,
              child: CustomPaint(
                painter: _GridPainter(),
              ),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 32),

                    // Logo centered
                    Center(
                      child: Text(
                        'SÓTANO',
                        style: GoogleFonts.ebGaramond(
                          fontSize: 32,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 6,
                          color: AppColors.starkWhite,
                        ),
                      ),
                    ),
                    const SizedBox(height: 64),

                    // Headline
                    Text(
                      '¿OLVIDASTE TU\nCONTRASEÑA?',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.ebGaramond(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 3,
                        color: AppColors.starkWhite,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Ingresa tu RUT para recuperar el acceso al archivo.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 14,
                        color: AppColors.onSurfaceVariant,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 56),

                    // RUT input
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'RUT / IDENTIFICACIÓN',
                          style: GoogleFonts.hankenGrotesk(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2.5,
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextField(
                          keyboardType: TextInputType.text,
                          style: GoogleFonts.jetBrainsMono(
                            fontSize: 16,
                            color: AppColors.starkWhite,
                          ),
                          decoration: InputDecoration(
                            hintText: '12.345.678-9',
                            hintStyle: GoogleFonts.jetBrainsMono(
                              fontSize: 16,
                              color: AppColors.outlineVariant,
                            ),
                            contentPadding:
                                const EdgeInsets.only(bottom: 12, top: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 48),

                    // Continue button
                    SotanoButton(
                      label: 'CONTINUAR',
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const ResetPasswordScreen()),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Back link
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(
                            Icons.arrow_back,
                            color: AppColors.onSurfaceVariant,
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'VOLVER AL INICIO DE SESIÓN',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 2,
                              color: AppColors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),

          // Decorative corner reference text
          Positioned(
            bottom: 24,
            left: 24,
            child: Opacity(
              opacity: 0.3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'REF: PWD_RECOVERY_V.1.0',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 8,
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(
                    'LOC: 33.4489° S, 70.6693° W',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 8,
                      color: AppColors.onSurfaceVariant,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 0.5;

    const step = 64.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
