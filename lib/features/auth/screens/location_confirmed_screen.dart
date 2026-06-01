import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'account_created_screen.dart';

class LocationConfirmedScreen extends StatelessWidget {
  const LocationConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background: subtle concentric circles decoration
          Positioned.fill(
            child: Opacity(
              opacity: 0.05,
              child: CustomPaint(painter: _ConcentricCirclesPainter()),
            ),
          ),

          // Top App Bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.background,
                border: Border(
                  bottom: BorderSide(color: AppColors.starkWhite, width: 1),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.menu, color: AppColors.starkWhite),
                      onPressed: null,
                    ),
                    Text(
                      'SÓTANO',
                      style: GoogleFonts.ebGaramond(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 4,
                        color: AppColors.starkWhite,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.search, color: AppColors.starkWhite),
                      onPressed: null,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Main content
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 64), // space for AppBar
                Expanded(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Check circle icon in bordered square
                          SizedBox(
                            width: 96,
                            height: 96,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 96,
                                  height: 96,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.starkWhite,
                                      width: 2,
                                    ),
                                  ),
                                ),
                                // Crosshair lines
                                Container(
                                  width: 1,
                                  height: 96,
                                  color: AppColors.starkWhite.withAlpha(51),
                                ),
                                Container(
                                  width: 96,
                                  height: 1,
                                  color: AppColors.starkWhite.withAlpha(51),
                                ),
                                const Icon(
                                  Icons.check_circle_outline,
                                  color: AppColors.starkWhite,
                                  size: 56,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),

                          // Headline
                          Text(
                            'UBICACIÓN\nSINCRONIZADA',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.ebGaramond(
                              fontSize: 32,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 6,
                              color: AppColors.starkWhite,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Technical description
                          Container(
                            padding: const EdgeInsets.only(left: 16),
                            decoration: const BoxDecoration(
                              border: Border(
                                left: BorderSide(
                                  color: Color(0x33FFFFFF),
                                  width: 1,
                                ),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Log_Session: 0x2A1F',
                                  style: GoogleFonts.jetBrainsMono(
                                    fontSize: 9,
                                    color: AppColors.onSurfaceVariant,
                                    letterSpacing: 2,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Coordenadas del archivo establecidas. Tu radio de búsqueda local ha sido actualizado para reflejar el inventario disponible en tu sector.',
                                  style: GoogleFonts.jetBrainsMono(
                                    fontSize: 12,
                                    color: AppColors.onSurfaceVariant,
                                    height: 1.6,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Technical coordinates tags
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              _CoordTag('Lat: 33.4489° S'),
                              _CoordTag('Lon: 70.6693° W'),
                              _CoordTag('Status: Stable'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // CTA button at bottom
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                  child: SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AccountCreatedScreen()),
                        (_) => false,
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.starkWhite,
                        foregroundColor: AppColors.inkBlack,
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'ENTRAR AL ARCHIVO',
                            style: GoogleFonts.hankenGrotesk(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 3,
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.arrow_forward, size: 14),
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

class _CoordTag extends StatelessWidget {
  final String text;
  const _CoordTag(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.outlineVariant, width: 1),
      ),
      child: Text(
        text,
        style: GoogleFonts.jetBrainsMono(
          fontSize: 9,
          color: AppColors.onSurfaceVariant,
          letterSpacing: 1,
        ),
      ),
    );
  }
}

class _ConcentricCirclesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    final center = Offset(size.width / 2, size.height / 2);
    canvas.drawCircle(center, size.width * 0.4, paint);
    canvas.drawCircle(center, size.width * 0.3, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
