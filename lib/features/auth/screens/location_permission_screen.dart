import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'location_confirmed_screen.dart';

class LocationPermissionScreen extends StatelessWidget {
  const LocationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background: dark atmospheric map placeholder
          Container(
            color: AppColors.inkBlack,
            child: Opacity(
              opacity: 0.35,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF1A1A1A),
                      Color(0xFF0A0A0A),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // Map decorative text
          Positioned(
            top: 80,
            left: 20,
            child: Opacity(
              opacity: 0.4,
              child: Text(
                'Scanning_Coordinate_Grid...\nLAT: 33.4489 S | LONG: 70.6693 W',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 9,
                  color: AppColors.starkWhite,
                  letterSpacing: 1,
                  height: 1.6,
                ),
              ),
            ),
          ),

          // Top app bar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.deepObsidian,
                border: Border(
                  bottom: BorderSide(color: AppColors.starkWhite, width: 1),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(left: 12),
                      child: Icon(Icons.menu, color: AppColors.starkWhite),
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
                    const Padding(
                      padding: EdgeInsets.only(right: 12),
                      child:
                          Icon(Icons.shopping_bag_outlined, color: AppColors.starkWhite),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Modal overlay
          Container(
            color: Colors.black.withAlpha(179),
          ),

          // Bottom modal sheet
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                color: AppColors.deepObsidian,
                border: Border.all(color: AppColors.starkWhite, width: 1),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Location pin icon
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.starkWhite, width: 1),
                    ),
                    child: const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.starkWhite,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Title
                  Text(
                    '¿PERMITIR QUE SÓTANO\nACCEDA A TU UBICACIÓN?',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.ebGaramond(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                      color: AppColors.starkWhite,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Description
                  Text(
                    'El acceso a tu ubicación nos permite filtrar las piezas de archivo disponibles en tu radio de cercanía.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13,
                      color: AppColors.onSurfaceVariant,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Buttons
                  _PermissionButton(
                    label: 'Permitir mientras se usa la app',
                    filled: true,
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LocationConfirmedScreen()),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _PermissionButton(
                    label: 'Permitir una vez',
                    filled: false,
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const LocationConfirmedScreen()),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(
                      'No permitir',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 12,
                        color: AppColors.outline,
                        letterSpacing: 1,
                      ),
                    ),
                  ),

                  // Dots indicator
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(width: 4, height: 4, color: AppColors.starkWhite),
                      const SizedBox(width: 6),
                      Container(
                          width: 4,
                          height: 4,
                          color: AppColors.outlineVariant),
                      const SizedBox(width: 6),
                      Container(
                          width: 4,
                          height: 4,
                          color: AppColors.outlineVariant),
                    ],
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

class _PermissionButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback onPressed;

  const _PermissionButton({
    required this.label,
    required this.filled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    if (filled) {
      return SizedBox(
        width: double.infinity,
        height: 52,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.starkWhite,
            foregroundColor: AppColors.inkBlack,
            shape:
                const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          ),
          child: Text(
            label,
            style: GoogleFonts.jetBrainsMono(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1,
            ),
          ),
        ),
      );
    }
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: AppColors.starkWhite, width: 1),
          foregroundColor: AppColors.starkWhite,
          shape:
              const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
        child: Text(
          label,
          style: GoogleFonts.jetBrainsMono(
            fontSize: 11,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
