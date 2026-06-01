import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  final _cityController = TextEditingController();

  @override
  void dispose() {
    _cityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 48),
              Row(
                children: [
                  Text(
                    'PASO',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.5,
                      color: AppColors.outline,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    '01 / 03',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 12,
                      color: AppColors.onSurface,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Step progress bar
              Row(
                children: List.generate(3, (i) {
                  return Expanded(
                    child: Container(
                      height: 1,
                      margin: EdgeInsets.only(right: i < 2 ? 4 : 0),
                      color: i == 0
                          ? AppColors.starkWhite
                          : AppColors.outlineVariant,
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),
              Text(
                '¿Dónde buscamos\ntus tesoros?',
                style: GoogleFonts.ebGaramond(
                  fontSize: 32,
                  fontWeight: FontWeight.w500,
                  color: AppColors.onSurface,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 28),
              TextField(
                controller: _cityController,
                style: GoogleFonts.hankenGrotesk(
                  color: AppColors.onSurface,
                  fontSize: 16,
                ),
                decoration: InputDecoration(
                  labelText: 'CIUDAD O REGIÓN',
                  prefixIcon: const Icon(
                    Icons.location_on_outlined,
                    color: AppColors.outline,
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Utilizamos tu ubicación para filtrar piezas únicas en tu radio de cercanía.',
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 13,
                  color: AppColors.onSurfaceVariant,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 28),
              // Map placeholder
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppColors.deepObsidian,
                  border: Border.all(color: AppColors.outlineVariant, width: 1),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.map_outlined,
                        color: AppColors.outlineVariant,
                        size: 28,
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Buscando...',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 11,
                          color: AppColors.outline,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.info_outline,
                      color: AppColors.outline, size: 12),
                  const SizedBox(width: 6),
                  Text(
                    '40.4168° N  /  3.7038° W',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: AppColors.outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              SotanoButton(
                label: 'GUARDAR Y EXPLORAR',
                hasArrow: true,
                onPressed: () {},
              ),
              const SizedBox(height: 12),
              SotanoButton(
                label: 'O USAR UBICACIÓN ACTUAL',
                secondary: true,
                onPressed: () {},
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
