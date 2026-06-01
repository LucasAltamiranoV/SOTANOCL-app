import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'login_screen.dart';

class PasswordResetSuccessScreen extends StatelessWidget {
  const PasswordResetSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background crosshair lines
          Positioned.fill(
            child: Opacity(
              opacity: 0.08,
              child: CustomPaint(painter: _CrosshairPainter()),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Fixed logo at top
                const SizedBox(height: 32),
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

                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Check icon with corner decorations
                          SizedBox(
                            width: 120,
                            height: 120,
                            child: Stack(
                              children: [
                                // Main bordered square
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.starkWhite,
                                      width: 1,
                                    ),
                                  ),
                                  child: const Center(
                                    child: Icon(
                                      Icons.done,
                                      color: AppColors.starkWhite,
                                      size: 60,
                                    ),
                                  ),
                                ),
                                // Top-left corner accent
                                Positioned(
                                  top: -4,
                                  left: -4,
                                  child: Container(
                                    width: 16,
                                    height: 16,
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                            color: AppColors.starkWhite,
                                            width: 2),
                                        left: BorderSide(
                                            color: AppColors.starkWhite,
                                            width: 2),
                                      ),
                                    ),
                                  ),
                                ),
                                // Bottom-right corner accent
                                Positioned(
                                  bottom: -4,
                                  right: -4,
                                  child: Container(
                                    width: 16,
                                    height: 16,
                                    decoration: const BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                            color: AppColors.starkWhite,
                                            width: 2),
                                        right: BorderSide(
                                            color: AppColors.starkWhite,
                                            width: 2),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),

                          // Headline
                          Text(
                            'CLAVE\nACTUALIZADA',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.ebGaramond(
                              fontSize: 36,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 4,
                              color: AppColors.starkWhite,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Description
                          Text(
                            'Tu acceso ha sido restaurado con éxito. Bienvenido de nuevo al archivo.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 14,
                              color: AppColors.onSurfaceVariant,
                              height: 1.7,
                            ),
                          ),
                          const SizedBox(height: 48),

                          // Ingresar button
                          SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: FilledButton(
                              onPressed: () => Navigator.pushAndRemoveUntil(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const LoginScreen()),
                                (_) => false,
                              ),
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.starkWhite,
                                foregroundColor: AppColors.inkBlack,
                                shape: const RoundedRectangleBorder(
                                    borderRadius: BorderRadius.zero),
                              ),
                              child: Text(
                                'INGRESAR',
                                style: GoogleFonts.hankenGrotesk(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 3,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Ref ID
                          Text(
                            'Ref ID: 00-STN-AUTH-SUCC',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 9,
                              color: AppColors.outlineVariant,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CrosshairPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1;

    // Vertical center line
    canvas.drawLine(
      Offset(size.width / 2, 0),
      Offset(size.width / 2, size.height),
      paint,
    );
    // Horizontal center line
    canvas.drawLine(
      Offset(0, size.height / 2),
      Offset(size.width, size.height / 2),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
