import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class VerificationFailedScreen extends StatelessWidget {
  const VerificationFailedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              // Header — logo
              const SizedBox(height: 40),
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

              const Spacer(),

              // Gothic X icon
              Center(
                child: SizedBox(
                  width: 80,
                  height: 80,
                  child: CustomPaint(
                    painter: _GothicXPainter(color: AppColors.starkWhite),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Error content
              Text(
                'CÓDIGO INVÁLIDO',
                textAlign: TextAlign.center,
                style: GoogleFonts.ebGaramond(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 4,
                  color: AppColors.starkWhite,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'El código ingresado no coincide o ha expirado. Por favor, intenta nuevamente.',
                textAlign: TextAlign.center,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 14,
                  color: AppColors.onSurfaceVariant,
                  height: 1.6,
                ),
              ),

              const Spacer(),

              // Action buttons
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.starkWhite,
                    foregroundColor: AppColors.inkBlack,
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.zero),
                  ),
                  child: Text(
                    'REINTENTAR',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 3,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'SOLICITAR NUEVO CÓDIGO',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                    color: AppColors.starkWhite,
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.starkWhite,
                  ),
                ),
              ),

              const SizedBox(height: 40),

              // Footer
              Container(
                width: 48,
                height: 1,
                color: AppColors.outline,
              ),
              const SizedBox(height: 12),
              Text(
                'Error Ref: VERIF_FAILURE_009',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 9,
                  color: AppColors.outline,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '© 2024 SÓTANO ARCHIVE CORE',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 9,
                  color: AppColors.outline,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class _GothicXPainter extends CustomPainter {
  final Color color;

  _GothicXPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final cx = size.width / 2;
    final cy = size.height / 2;

    // Diagonal line top-left to bottom-right
    canvas.drawLine(
      Offset(cx - size.width * 0.35, cy - size.height * 0.35),
      Offset(cx + size.width * 0.35, cy + size.height * 0.35),
      paint,
    );
    // Diagonal line top-right to bottom-left
    canvas.drawLine(
      Offset(cx + size.width * 0.35, cy - size.height * 0.35),
      Offset(cx - size.width * 0.35, cy + size.height * 0.35),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
