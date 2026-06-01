import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final _subjectController = TextEditingController();
  final _messageController = TextEditingController();
  String? _selectedCategory;

  static const _categories = [
    ('pedidos', 'Logística y Pedidos'),
    ('archivo', 'Curaduría de Archivo'),
    ('cuenta', 'Gestión de Identidad'),
    ('pagos', 'Transacciones y Errores'),
    ('otro', 'Misceláneo'),
  ];

  @override
  void dispose() {
    _subjectController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'SÓTANO',
          style: GoogleFonts.ebGaramond(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            letterSpacing: 4,
            color: AppColors.starkWhite,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.starkWhite),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: AppColors.starkWhite, width: 2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SOPORTE TÉCNICO',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2,
                      color: AppColors.outline,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'CENTRO DE AYUDA',
                    style: GoogleFonts.ebGaramond(
                      fontSize: 32,
                      fontWeight: FontWeight.w500,
                      color: AppColors.starkWhite,
                      height: 1.1,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Instructions box
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.deepObsidian,
                border: Border.all(color: AppColors.starkWhite, width: 1),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'INSTRUCCIONES',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: AppColors.outlineVariant,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '"El archivo es eterno, la duda es temporal. Describe tu inconveniente con precisión quirúrgica."',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 13,
                      color: AppColors.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.schedule_outlined,
                          color: AppColors.onSurface, size: 14),
                      const SizedBox(width: 8),
                      Text(
                        'RESPUESTA: 24-48H',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.lock_outline,
                          color: AppColors.onSurface, size: 14),
                      const SizedBox(width: 8),
                      Text(
                        'CIFRADO DE EXTREMO A EXTREMO',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Form
            _buildUnderlineField(
              label: 'ASUNTO',
              controller: _subjectController,
              hint: 'Breve descripción de la consulta',
            ),
            const SizedBox(height: 32),

            // Category dropdown
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CATEGORÍA',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                    color: AppColors.starkWhite,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  hint: Text(
                    'Selecciona una opción',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 14,
                      color: AppColors.outlineVariant,
                    ),
                  ),
                  dropdownColor: AppColors.surfaceContainerHigh,
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 14,
                    color: AppColors.starkWhite,
                  ),
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: AppColors.outline),
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.only(bottom: 12),
                  ),
                  items: _categories
                      .map((c) => DropdownMenuItem(
                            value: c.$1,
                            child: Text(c.$2),
                          ))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedCategory = v),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Message field
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MENSAJE',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                    color: AppColors.starkWhite,
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _messageController,
                  maxLines: 6,
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 14,
                    color: AppColors.starkWhite,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Detalla tu situación aquí...',
                    hintStyle: GoogleFonts.hankenGrotesk(
                      fontSize: 14,
                      color: AppColors.outlineVariant,
                    ),
                    contentPadding: const EdgeInsets.only(bottom: 8),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Submit button
            SotanoButton(
              label: 'ENVIAR TICKET',
              hasArrow: true,
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnderlineField({
    required String label,
    required TextEditingController controller,
    String? hint,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
            color: AppColors.starkWhite,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          style: GoogleFonts.hankenGrotesk(
            fontSize: 14,
            color: AppColors.starkWhite,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: GoogleFonts.hankenGrotesk(
              fontSize: 14,
              color: AppColors.outlineVariant,
            ),
            contentPadding: const EdgeInsets.only(bottom: 8),
          ),
        ),
      ],
    );
  }
}
