import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'location_permission_screen.dart';

class VerificationSuccessScreen extends StatelessWidget {
  const VerificationSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Logo
            Padding(
              padding: const EdgeInsets.only(top: 40, bottom: 24),
              child: Center(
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
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Check icon in square with inner rotated square decoration
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // Outer square
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: AppColors.starkWhite,
                                width: 1,
                              ),
                            ),
                          ),
                          // Inner rotated square (decorative)
                          Transform.rotate(
                            angle: 0.785398, // 45 degrees
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: AppColors.starkWhite.withAlpha(50),
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                          // Checkmark
                          const Icon(
                            Icons.check,
                            color: AppColors.starkWhite,
                            size: 48,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Headline
                    Text(
                      'ACCESO\nCONCEDIDO',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.ebGaramond(
                        fontSize: 32,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 6,
                        color: AppColors.starkWhite,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Description
                    Text(
                      'Tu identidad ha sido verificada con éxito.\nBienvenido al archivo.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 15,
                        color: AppColors.outline,
                        height: 1.7,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // CTA button + footer
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LocationPermissionScreen()),
                      ),
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.starkWhite,
                        foregroundColor: AppColors.inkBlack,
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.zero),
                      ),
                      child: Text(
                        'INGRESAR AL SÓTANO',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 3,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'SÓTANO ARCHIVE © 2024',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 9,
                          color: AppColors.outline,
                          letterSpacing: 1,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            'PRIVACIDAD',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 9,
                              color: AppColors.outline,
                              letterSpacing: 1,
                            ),
                          ),
                          Text(
                            ' / ',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 9,
                              color: AppColors.outlineVariant,
                            ),
                          ),
                          Text(
                            'TÉRMINOS',
                            style: GoogleFonts.jetBrainsMono(
                              fontSize: 9,
                              color: AppColors.outline,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
