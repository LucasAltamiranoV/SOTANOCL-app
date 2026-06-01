import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';
import '../widgets/sotano_text_field.dart';
import 'login_screen.dart';
import 'terms_screen.dart';
import 'verification_select_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _acceptTerms = false;
  String? _selectedRegion;
  String? _selectedCity;
  String? _selectedHousingType;

  static const _regions = [
    'Región Metropolitana',
    'Valparaíso',
    'Biobío',
    'Maule',
    'O\'Higgins',
    'Araucanía',
    'Los Lagos',
    'Coquimbo',
    'Atacama',
    'Tarapacá',
    'Antofagasta',
    'Arica y Parinacota',
    'Ñuble',
    'Los Ríos',
    'Aysén',
    'Magallanes',
  ];

  static const _citiesByRegion = <String, List<String>>{
    'Región Metropolitana': ['Santiago', 'Maipú', 'Puente Alto', 'La Florida'],
    'Valparaíso': ['Valparaíso', 'Viña del Mar', 'Quilpué', 'Villa Alemana'],
  };

  static const _housingTypes = ['Casa', 'Departamento', 'Otro'];

  List<String> get _availableCities {
    if (_selectedRegion == null) return [];
    return _citiesByRegion[_selectedRegion!] ?? [_selectedRegion!];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 48),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'SÓTANO',
                      style: GoogleFonts.ebGaramond(
                        fontSize: 28,
                        fontWeight: FontWeight.w500,
                        color: AppColors.starkWhite,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      ),
                      child: Text(
                        'Inicia Sesión',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 13,
                          color: AppColors.onSurface,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.outlineVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 36),
                Text(
                  'Únete al Archivo',
                  style: GoogleFonts.ebGaramond(
                    fontSize: 32,
                    fontWeight: FontWeight.w500,
                    color: AppColors.onSurface,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Curaduría subterránea, moda circular\ny piezas que desafían el tiempo.',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 14,
                    color: AppColors.onSurfaceVariant,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 36),

                // --- Personal data ---
                SotanoTextField(label: 'NOMBRE COMPLETO'),
                const SizedBox(height: 20),
                SotanoTextField(
                  label: 'DIRECCIÓN DE EMAIL',
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 20),
                SotanoTextField(
                  label: 'RUT',
                  hint: '12.345.678-9',
                ),
                const SizedBox(height: 28),

                // --- Address section label ---
                Text(
                  'DIRECCIÓN DE DESPACHO',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                    color: AppColors.outline,
                  ),
                ),
                const SizedBox(height: 4),
                Container(height: 1, color: AppColors.outlineVariant),
                const SizedBox(height: 20),

                // Region dropdown
                _SotanoDropdown(
                  label: 'REGIÓN',
                  value: _selectedRegion,
                  items: _regions,
                  onChanged: (v) => setState(() {
                    _selectedRegion = v;
                    _selectedCity = null;
                  }),
                ),
                const SizedBox(height: 20),

                // City dropdown
                _SotanoDropdown(
                  label: 'CIUDAD',
                  value: _selectedCity,
                  items: _availableCities,
                  onChanged: (v) => setState(() => _selectedCity = v),
                ),
                const SizedBox(height: 20),

                SotanoTextField(
                  label: 'CÓDIGO POSTAL',
                  keyboardType: TextInputType.number,
                  hint: '8320000',
                ),
                const SizedBox(height: 20),

                SotanoTextField(
                  label: 'CALLE',
                  hint: 'AVENIDA SIEMPRE VIVA',
                ),
                const SizedBox(height: 20),

                SotanoTextField(
                  label: 'NÚMERO',
                  keyboardType: TextInputType.number,
                  hint: '742',
                ),
                const SizedBox(height: 20),

                // Housing type dropdown
                _SotanoDropdown(
                  label: 'TIPO DE DOMICILIO',
                  value: _selectedHousingType,
                  items: _housingTypes,
                  onChanged: (v) =>
                      setState(() => _selectedHousingType = v),
                ),
                const SizedBox(height: 20),

                SotanoTextField(
                  label: 'NÚMERO DE TELÉFONO',
                  keyboardType: TextInputType.phone,
                  hint: '+56 9 1234 5678',
                ),
                const SizedBox(height: 20),
                SotanoTextField(label: 'CONTRASEÑA', isPassword: true),
                const SizedBox(height: 20),
                SotanoTextField(label: 'REPETIR CONTRASEÑA', isPassword: true),
                const SizedBox(height: 28),

                // Terms checkbox
                GestureDetector(
                  onTap: () =>
                      setState(() => _acceptTerms = !_acceptTerms),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Checkbox(
                        value: _acceptTerms,
                        onChanged: (v) =>
                            setState(() => _acceptTerms = v ?? false),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text.rich(
                            TextSpan(
                              text: 'Acepto los ',
                              style: GoogleFonts.hankenGrotesk(
                                fontSize: 12,
                                color: AppColors.onSurfaceVariant,
                                height: 1.5,
                              ),
                              children: [
                                WidgetSpan(
                                  child: GestureDetector(
                                    onTap: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              const TermsScreen()),
                                    ),
                                    child: Text(
                                      'Términos de Servicio',
                                      style: GoogleFonts.hankenGrotesk(
                                        fontSize: 12,
                                        color: AppColors.starkWhite,
                                        decoration: TextDecoration.underline,
                                        decorationColor: AppColors.outline,
                                        height: 1.5,
                                      ),
                                    ),
                                  ),
                                ),
                                TextSpan(
                                  text:
                                      ' y reconozco que he leído la Política de Privacidad del Archivo',
                                  style: GoogleFonts.hankenGrotesk(
                                    fontSize: 12,
                                    color: AppColors.onSurfaceVariant,
                                    height: 1.5,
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
                const SizedBox(height: 32),
                SotanoButton(
                  label: 'CREAR CUENTA ARCHIVO',
                  hasArrow: true,
                  onPressed: _acceptTerms
                      ? () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const VerificationSelectScreen(),
                            ),
                          )
                      : null,
                ),
                const SizedBox(height: 24),
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    ),
                    child: Text(
                      'Acceder al Sótano',
                      style: GoogleFonts.hankenGrotesk(
                        fontSize: 13,
                        color: AppColors.onSurface,
                        decoration: TextDecoration.underline,
                        decorationColor: AppColors.outlineVariant,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SotanoDropdown extends StatelessWidget {
  final String label;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _SotanoDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      hint: Text(
        'Seleccionar $label'.toLowerCase(),
        style: GoogleFonts.hankenGrotesk(
          fontSize: 14,
          color: AppColors.outlineVariant,
        ),
      ),
      dropdownColor: AppColors.surfaceContainerHigh,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: AppColors.outline),
      style: GoogleFonts.hankenGrotesk(
        fontSize: 14,
        color: AppColors.starkWhite,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.hankenGrotesk(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.5,
          color: AppColors.onSurfaceVariant,
        ),
      ),
      items: items
          .map((item) => DropdownMenuItem(value: item, child: Text(item)))
          .toList(),
      onChanged: items.isEmpty ? null : onChanged,
    );
  }
}
