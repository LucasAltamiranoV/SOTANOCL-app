import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import '../widgets/sotano_button.dart';
import '../widgets/sotano_text_field.dart';
import 'profile_syncing_screen.dart';
import 'recovery_methods_screen.dart';
import 'register_screen.dart';
import 'verification_select_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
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
                const SizedBox(height: 60),
                Text(
                  'SÓTANO',
                  style: GoogleFonts.ebGaramond(
                    fontSize: 40,
                    fontWeight: FontWeight.w500,
                    color: AppColors.starkWhite,
                    height: 1.0,
                  ),
                ),
                Text(
                  'ARCHIVE',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 5.0,
                    color: AppColors.outlineVariant,
                  ),
                ),
                const SizedBox(height: 52),
                Text(
                  'AUTENTICACIÓN REQUERIDA',
                  style: GoogleFonts.hankenGrotesk(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2.5,
                    color: AppColors.outline,
                  ),
                ),
                const SizedBox(height: 32),
                SotanoTextField(
                  label: 'CORREO ELECTRÓNICO O TELÉFONO',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 24),
                SotanoTextField(
                  label: 'CONTRASEÑA',
                  controller: _passwordController,
                  isPassword: true,
                ),
                const SizedBox(height: 40),
                SotanoButton(
                  label: 'INICIAR SESIÓN',
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const VerificationSelectScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SotanoButton(
                  label: 'INICIAR SESIÓN CON GOOGLE',
                  secondary: true,
                  leadingIcon: SvgPicture.string(
                    '''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24">
                      <path fill="#ffffff" d="M22.56 12.25c0-.78-.07-1.53-.2-2.25H12v4.26h5.92c-.26 1.37-1.04 2.53-2.21 3.31v2.77h3.57c2.08-1.92 3.28-4.74 3.28-8.09z"/>
                      <path fill="#ffffff" d="M12 23c2.97 0 5.46-.98 7.28-2.66l-3.57-2.77c-.98.66-2.23 1.06-3.71 1.06-2.86 0-5.29-1.93-6.16-4.53H2.18v2.84C3.99 20.53 7.7 23 12 23z"/>
                      <path fill="#ffffff" d="M5.84 14.09c-.22-.66-.35-1.36-.35-2.09s.13-1.43.35-2.09V7.07H2.18C1.43 8.55 1 10.22 1 12s.43 3.45 1.18 4.93l2.85-2.22.81-.62z"/>
                      <path fill="#ffffff" d="M12 5.38c1.62 0 3.06.56 4.21 1.64l3.15-3.15C17.45 2.09 14.97 1 12 1 7.7 1 3.99 3.47 2.18 7.07l3.66 2.84c.87-2.6 3.3-4.53 6.16-4.53z"/>
                    </svg>''',
                    width: 14,
                    height: 14,
                  ),
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfileSyncingScreen(),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RecoveryMethodsScreen(),
                        ),
                      ),
                      child: Text(
                        'RECUPERAR CONTRASEÑA',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: AppColors.onSurfaceVariant,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.outlineVariant,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const RegisterScreen()),
                      ),
                      child: Text(
                        'CREAR CUENTA',
                        style: GoogleFonts.hankenGrotesk(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          color: AppColors.starkWhite,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.outlineVariant,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 80),
                RichText(
                  text: TextSpan(
                    style: GoogleFonts.jetBrainsMono(
                      fontSize: 9,
                      color: AppColors.outlineVariant,
                      height: 1.8,
                    ),
                    children: [
                      const TextSpan(
                        text:
                            'ACCESO RESTRINGIDO A CLIENTES REGISTRADOS\nY ARCHIVO HISTÓRICO. © 2026 SÓTANO\nDESARROLLADO POR ',
                      ),
                      TextSpan(
                        text: 'DEADLOCK STUDIOS SPA',
                        style: const TextStyle(
                          color: AppColors.onSurfaceVariant,
                          decoration: TextDecoration.underline,
                          decorationColor: AppColors.outlineVariant,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
