import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';

class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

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
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_bag_outlined),
            onPressed: null,
            color: AppColors.starkWhite,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: AppColors.starkWhite),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 32, 20, 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero header with left border
            Container(
              padding: const EdgeInsets.only(left: 16),
              decoration: const BoxDecoration(
                border: Border(
                  left: BorderSide(color: AppColors.starkWhite, width: 2),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LEGAL / POLÍTICAS',
                    style: GoogleFonts.hankenGrotesk(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2.5,
                      color: AppColors.outline,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'TÉRMINOS DEL ARCHIVO',
                    style: GoogleFonts.ebGaramond(
                      fontSize: 28,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                      color: AppColors.starkWhite,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'ÚLTIMA ACTUALIZACIÓN: NOVIEMBRE 2023',
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 10,
                      color: AppColors.outline,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),

            // Section 1
            _LegalSection(
              number: '1',
              title: 'USO DEL SERVICIO',
              paragraphs: const [
                'SÓTANO es una plataforma de archivo y curaduría de indumentaria de vanguardia. Al acceder a nuestro catálogo, usted acepta los términos de rigor y respeto hacia la propiedad intelectual de los diseñadores presentados. El acceso al servicio está restringido a individuos con capacidad legal para transaccionar en el mercado de archivo.',
                'Cualquier uso indebido de las imágenes, metadatos o descripciones técnicas de las piezas resultará en la revocación inmediata de su acceso al archivo digital y físico.',
              ],
            ),

            // Section 2
            _LegalSection(
              number: '2',
              title: 'CURADURÍA Y AUTENTICIDAD',
              paragraphs: const [
                'Cada pieza listada en SÓTANO ha sido sometida a un riguroso proceso de autenticación por expertos en historia de la moda. Garantizamos la procedencia de cada artículo. Sin embargo, debido a la naturaleza vintage y de archivo de los productos, las imperfecciones se consideran parte de la narrativa histórica de la prenda.',
                '"La pátina del tiempo no es un defecto, sino un certificado de existencia."',
              ],
              lastParagraphItalic: true,
            ),

            // Section 3
            _LegalSection(
              number: '3',
              title: 'PRIVACIDAD',
              paragraphs: const [
                'Su privacidad es absoluta. SÓTANO opera bajo protocolos de encriptación de nivel industrial. No compartimos datos de adquisición con terceros. Su historial de curaduría personal permanece en nuestro "búnker" digital, accesible solo para usted bajo protocolos de seguridad de dos factores.',
                'Nos reservamos el derecho de utilizar datos anonimizados para el estudio de tendencias macro en el mercado de archivo sin comprometer su identidad individual.',
              ],
            ),

            // Section 4
            _LegalSection(
              number: '4',
              title: 'LOGÍSTICA DE ARCHIVO',
              paragraphs: const [
                'Los envíos se realizan en embalajes técnicos diseñados para la conservación textil. SÓTANO no se hace responsable por demoras en aduanas internacionales, aunque asistimos en toda la documentación necesaria para piezas de valor museístico.',
              ],
            ),

            const SizedBox(height: 48),

            // Back button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.starkWhite, width: 2),
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero),
                  foregroundColor: AppColors.starkWhite,
                ),
                child: Text(
                  'VOLVER',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 3,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                'SÓTANO / ARCHIVE / 2024',
                style: GoogleFonts.jetBrainsMono(
                  fontSize: 10,
                  color: AppColors.outline,
                  letterSpacing: 2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LegalSection extends StatelessWidget {
  final String number;
  final String title;
  final List<String> paragraphs;
  final bool lastParagraphItalic;

  const _LegalSection({
    required this.number,
    required this.title,
    required this.paragraphs,
    this.lastParagraphItalic = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$number. $title',
                  style: GoogleFonts.ebGaramond(
                    fontSize: 24,
                    fontWeight: FontWeight.w500,
                    color: AppColors.starkWhite,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  height: 1,
                  color: AppColors.outlineVariant,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ...paragraphs.asMap().entries.map((e) {
            final isLast = e.key == paragraphs.length - 1;
            final isItalic = isLast && lastParagraphItalic;
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Text(
                e.value,
                style: GoogleFonts.hankenGrotesk(
                  fontSize: 15,
                  color: AppColors.onSurfaceVariant,
                  height: 1.7,
                  fontStyle:
                      isItalic ? FontStyle.italic : FontStyle.normal,
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}
