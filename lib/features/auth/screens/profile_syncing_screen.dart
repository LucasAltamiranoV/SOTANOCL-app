import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_colors.dart';
import 'account_created_screen.dart';

class ProfileSyncingScreen extends StatefulWidget {
  const ProfileSyncingScreen({super.key});

  @override
  State<ProfileSyncingScreen> createState() => _ProfileSyncingScreenState();
}

class _ProfileSyncingScreenState extends State<ProfileSyncingScreen>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controllers = List.generate(
      3,
      (i) => AnimationController(
        duration: const Duration(seconds: 3),
        vsync: this,
      )..repeat(),
    );
    _animations = _controllers.asMap().entries.map((e) {
      return Tween<double>(begin: 0, end: 1).animate(
        CurvedAnimation(
          parent: e.value,
          curve: Curves.easeOut,
        ),
      );
    }).toList();

    // Stagger delays
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(Duration(seconds: i), () {
        if (mounted) {
          _controllers[i].forward();
          _controllers[i].repeat();
        }
      });
    }

    // Auto-navigate after sync animation completes
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AccountCreatedScreen()),
        );
      }
    });
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Corner accents (brutalist)
          ..._cornerAccents(),

          // Main content
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Faded SÓTANO text
                  Text(
                    'SÓTANO',
                    style: GoogleFonts.ebGaramond(
                      fontSize: 28,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 4,
                      color: AppColors.starkWhite.withAlpha(51),
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Pulsing rings + Google icon
                  SizedBox(
                    width: 192,
                    height: 192,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Pulsing rings (3)
                        ..._animations.asMap().entries.map((e) {
                          final sizes = [96.0, 128.0, 160.0];
                          return AnimatedBuilder(
                            animation: e.value,
                            builder: (ctx, child) {
                              return Opacity(
                                opacity: (1 - e.value.value).clamp(0.0, 1.0),
                                child: Container(
                                  width: sizes[e.key] +
                                      (sizes[e.key] * 0.3 * e.value.value),
                                  height: sizes[e.key] +
                                      (sizes[e.key] * 0.3 * e.value.value),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: AppColors.starkWhite,
                                      width: 1,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        }),

                        // Google icon square
                        Container(
                          width: 72,
                          height: 72,
                          decoration: BoxDecoration(
                            color: AppColors.background,
                            border: Border.all(
                              color: AppColors.starkWhite,
                              width: 1,
                            ),
                          ),
                          child: const Center(
                            child: _GoogleColorIcon(),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),

                  // Loading text
                  Text(
                    'SINCRONIZANDO CON EL ARCHIVO...',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.ebGaramond(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 4,
                      color: AppColors.starkWhite,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Autenticando Identidad Digital',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 11,
                          color: AppColors.onSurfaceVariant,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Blinking dot
                      _BlinkingDot(),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Bottom tech details
          Positioned(
            bottom: 32,
            left: 24,
            right: 24,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.only(left: 10),
                  decoration: const BoxDecoration(
                    border: Border(
                      left: BorderSide(color: AppColors.starkWhite, width: 1),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Protocolo: 0x992_SOTANO',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 9,
                          color: AppColors.onSurfaceVariant,
                          letterSpacing: 1,
                        ),
                      ),
                      Text(
                        'Estado: Encriptación Activa',
                        style: GoogleFonts.jetBrainsMono(
                          fontSize: 9,
                          color: AppColors.onSurfaceVariant,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  'Sesión Segura',
                  style: GoogleFonts.jetBrainsMono(
                    fontSize: 9,
                    color: AppColors.starkWhite,
                    letterSpacing: 3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _cornerAccents() {
    const size = 32.0;
    const margin = 16.0;
    final paint = AppColors.starkWhite;

    Widget corner({
      required Alignment alignment,
      required bool borderTop,
      required bool borderLeft,
    }) {
      return Positioned(
        top: alignment == Alignment.topLeft || alignment == Alignment.topRight
            ? margin
            : null,
        bottom:
            alignment == Alignment.bottomLeft || alignment == Alignment.bottomRight
                ? margin
                : null,
        left: alignment == Alignment.topLeft || alignment == Alignment.bottomLeft
            ? margin
            : null,
        right:
            alignment == Alignment.topRight || alignment == Alignment.bottomRight
                ? margin
                : null,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            border: Border(
              top: borderTop
                  ? BorderSide(color: paint, width: 1)
                  : BorderSide.none,
              bottom: !borderTop
                  ? BorderSide(color: paint, width: 1)
                  : BorderSide.none,
              left: borderLeft
                  ? BorderSide(color: paint, width: 1)
                  : BorderSide.none,
              right: !borderLeft
                  ? BorderSide(color: paint, width: 1)
                  : BorderSide.none,
            ),
          ),
        ),
      );
    }

    return [
      corner(alignment: Alignment.topLeft, borderTop: true, borderLeft: true),
      corner(alignment: Alignment.topRight, borderTop: true, borderLeft: false),
      corner(
          alignment: Alignment.bottomLeft, borderTop: false, borderLeft: true),
      corner(
          alignment: Alignment.bottomRight,
          borderTop: false,
          borderLeft: false),
    ];
  }
}

class _BlinkingDot extends StatefulWidget {
  @override
  State<_BlinkingDot> createState() => _BlinkingDotState();
}

class _BlinkingDotState extends State<_BlinkingDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: Container(
        width: 5,
        height: 5,
        decoration: const BoxDecoration(
          color: AppColors.starkWhite,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _GoogleColorIcon extends StatelessWidget {
  const _GoogleColorIcon();

  @override
  Widget build(BuildContext context) {
    // White monochrome G for dark mode
    return const Icon(
      Icons.g_mobiledata_rounded,
      color: AppColors.starkWhite,
      size: 40,
    );
  }
}
