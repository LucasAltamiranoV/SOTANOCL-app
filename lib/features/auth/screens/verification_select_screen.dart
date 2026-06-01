import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';
import 'support_screen.dart';
import 'verification_screen.dart';

enum VerificationMethod { email, sms }

class VerificationSelectScreen extends StatefulWidget {
  const VerificationSelectScreen({super.key});

  @override
  State<VerificationSelectScreen> createState() =>
      _VerificationSelectScreenState();
}

class _VerificationSelectScreenState extends State<VerificationSelectScreen> {
  VerificationMethod? _selected;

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
              const SizedBox(height: 44),
              Text(
                'ELIGE TU MÉTODO\nDE VERIFICACIÓN',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2.0,
                  color: AppColors.onSurface,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Para asegurar tu cuenta, necesitamos verificar tu identidad. Selecciona cómo deseas recibir tu código de seguridad.',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 14,
                  color: AppColors.onSurfaceVariant,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 32),
              _MethodCard(
                icon: Icons.mail_outline,
                label: 'CORREO ELECTRÓNICO',
                description: 'Recibe el código en tu bandeja de entrada',
                isSelected: _selected == VerificationMethod.email,
                onTap: () =>
                    setState(() => _selected = VerificationMethod.email),
              ),
              const SizedBox(height: 12),
              _MethodCard(
                icon: Icons.smartphone_outlined,
                label: 'MENSAJE DE TEXTO (SMS)',
                description: 'Recibe el código en tu teléfono móvil',
                isSelected: _selected == VerificationMethod.sms,
                onTap: () =>
                    setState(() => _selected = VerificationMethod.sms),
              ),
              const Spacer(),
              SotanoButton(
                label: 'CONTINUAR',
                hasArrow: true,
                onPressed: _selected == null
                    ? null
                    : () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VerificationScreen(
                              method: _selected!,
                            ),
                          ),
                        ),
              ),
              const SizedBox(height: 20),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const SupportScreen()),
                  ),
                  child: Text(
                    '¿Necesitas ayuda con el acceso?',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 12,
                      color: AppColors.onSurfaceVariant,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.outlineVariant,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  'VERIFICATION_MODULE_V.1.0',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 9,
                    color: AppColors.outlineVariant,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _MethodCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String description;
  final bool isSelected;
  final VoidCallback onTap;

  const _MethodCard({
    required this.icon,
    required this.label,
    required this.description,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.surfaceContainerHigh : Colors.transparent,
          border: Border.all(
            color:
                isSelected ? AppColors.starkWhite : AppColors.outlineVariant,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected
                  ? AppColors.starkWhite
                  : AppColors.onSurfaceVariant,
              size: 20,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
                      color: isSelected
                          ? AppColors.starkWhite
                          : AppColors.onSurface,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    description,
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13,
                      color: AppColors.onSurfaceVariant,
                    ),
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
