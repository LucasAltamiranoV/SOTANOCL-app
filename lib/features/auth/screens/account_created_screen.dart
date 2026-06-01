import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'login_screen.dart';

class AccountCreatedScreen extends StatelessWidget {
  const AccountCreatedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deepObsidian,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Logo text
                    Text(
                      'SÓTANO',
                      style: GoogleFonts.ebGaramond(
                        fontSize: 40,
                        fontWeight: FontWeight.w500,
                        letterSpacing: 8,
                        color: AppColors.starkWhite,
                      ),
                    ),
                    const SizedBox(height: 48),

                    // Success headline
                    Text(
                      'BIENVENIDO AL ARCHIVO',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 4,
                        color: AppColors.starkWhite,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      child: Container(height: 1, color: AppColors.starkWhite),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tu perfil ha sido registrado con éxito. Ya puedes comenzar a explorar el archivo subterráneo y las piezas más exclusivas de la curaduría actual.',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 14,
                        color: AppColors.onSurfaceVariant,
                        height: 1.7,
                      ),
                    ),
                    const SizedBox(height: 40),

                    // Verified user icon between lines
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 40,
                          height: 1,
                          color: AppColors.starkWhite,
                        ),
                        const SizedBox(width: 16),
                        const Icon(
                          Icons.verified_user_outlined,
                          color: AppColors.starkWhite,
                          size: 28,
                        ),
                        const SizedBox(width: 16),
                        Container(
                          width: 40,
                          height: 1,
                          color: AppColors.starkWhite,
                        ),
                      ],
                    ),
                    const SizedBox(height: 56),

                    // CTA button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'INGRESAR AL SÓTANO',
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
                    const SizedBox(height: 24),

                    // Access ID
                    Text(
                      'ID DE ACCESO: STN-99432-RC',
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: 9,
                        color: AppColors.outline,
                        letterSpacing: 3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
