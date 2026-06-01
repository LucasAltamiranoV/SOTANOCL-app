import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';
import 'recover_password_rut_screen.dart';

enum RecoveryMethod { email, faceId }

class RecoveryMethodsScreen extends StatefulWidget {
  const RecoveryMethodsScreen({super.key});

  @override
  State<RecoveryMethodsScreen> createState() => _RecoveryMethodsScreenState();
}

class _RecoveryMethodsScreenState extends State<RecoveryMethodsScreen> {
  RecoveryMethod _selected = RecoveryMethod.email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 48),

              // Logo
              Text(
                'SÓTANO',
                style: GoogleFonts.ebGaramond(
                  fontSize: 36,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 6,
                  color: AppColors.starkWhite,
                ),
              ),
              const SizedBox(height: 32),

              // Title
              Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: const BoxDecoration(
                  border: Border.symmetric(
                    horizontal: BorderSide(
                      color: AppColors.outlineVariant,
                      width: 1,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    'MÉTODO DE VERIFICACIÓN',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.ebGaramond(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 4,
                      color: AppColors.starkWhite,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'SELECCIONA CÓMO DESEAS VALIDAR TU IDENTIDAD.',
                textAlign: TextAlign.center,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.5,
                  color: AppColors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 32),

              // Radio cards
              _RecoveryCard(
                icon: Icons.mail_outline,
                label: 'CORREO ELECTRÓNICO',
                isSelected: _selected == RecoveryMethod.email,
                onTap: () =>
                    setState(() => _selected = RecoveryMethod.email),
              ),
              const SizedBox(height: 12),
              _RecoveryCard(
                icon: Icons.face_outlined,
                label: 'FACE ID',
                isSelected: _selected == RecoveryMethod.faceId,
                onTap: () =>
                    setState(() => _selected = RecoveryMethod.faceId),
              ),

              const Spacer(),

              // Confirm button
              SotanoButton(
                label: 'CONFIRMAR',
                hasArrow: true,
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const RecoverPasswordRutScreen()),
                ),
              ),
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: Text(
                  'Volver a inicio',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 11,
                    color: AppColors.onSurfaceVariant,
                    letterSpacing: 1,
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Footer
              Text(
                'EST. 2024 / ARCHIVAL FOOTWEAR & GARMENTS',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 9,
                  color: AppColors.outlineVariant,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class _RecoveryCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _RecoveryCard({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.starkWhite
              : AppColors.deepObsidian,
          border: Border.all(
            color: isSelected ? AppColors.starkWhite : AppColors.outlineVariant,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.inkBlack : AppColors.starkWhite,
              size: 24,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.5,
                  color:
                      isSelected ? AppColors.inkBlack : AppColors.onSurface,
                ),
              ),
            ),
            // Radio indicator
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                border: Border.all(
                  color: isSelected
                      ? AppColors.inkBlack
                      : AppColors.outlineVariant,
                  width: 1,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 8,
                        height: 8,
                        color: AppColors.inkBlack,
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
