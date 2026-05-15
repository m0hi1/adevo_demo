import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../features/manager/manager_flow_screen.dart';
import '../../features/staff/staff_learning_screen.dart';
import '../../shared/widgets.dart';

class RoleSelectionScreen extends StatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  State<RoleSelectionScreen> createState() => _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends State<RoleSelectionScreen>
    with TickerProviderStateMixin {
  late final AnimationController _intro;
  late final AnimationController _drift;

  @override
  void initState() {
    super.initState();
    _intro = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();
    _drift = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _intro.dispose();
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DemoShell(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 820;
          final logo = _Logotype(compact: compact, intro: _intro);
          final tagline = _Tagline(compact: compact, intro: _intro);
          final pills = _TagPills(intro: _intro);
          final mockups = _AnimatedScreens(
            drift: _drift,
            intro: _intro,
            compact: compact,
          );
          final ctas = _CtaRow(
            intro: _intro,
            compact: compact,
            onManager: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(builder: (_) => const ManagerFlowScreen()),
            ),
            onStaff: () => Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(builder: (_) => const StaffLearningScreen()),
            ),
          );

          if (compact) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 22, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _BrandTag(),
                  const SizedBox(height: 10),
                  logo,
                  const SizedBox(height: 12),
                  tagline,
                  const SizedBox(height: 14),
                  pills,
                  const SizedBox(height: 14),
                  Expanded(child: Center(child: mockups)),
                  const SizedBox(height: 14),
                  ctas,
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.fromLTRB(40, 28, 40, 28),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 6,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const _BrandTag(),
                      const SizedBox(height: 16),
                      logo,
                      const SizedBox(height: 18),
                      tagline,
                      const SizedBox(height: 22),
                      pills,
                      const SizedBox(height: 28),
                      ctas,
                    ],
                  ),
                ),
                const SizedBox(width: 32),
                Expanded(flex: 5, child: Center(child: mockups)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _BrandTag extends StatelessWidget {
  const _BrandTag();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 1,
          color: AppColors.gold.withValues(alpha: .55),
        ),
        const SizedBox(width: 10),
        const Text(
          'ADEVO · HOSPITALITY AI',
          style: TextStyle(
            color: AppColors.gold,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.6,
          ),
        ),
      ],
    );
  }
}

class _Logotype extends StatelessWidget {
  const _Logotype({required this.compact, required this.intro});
  final bool compact;
  final AnimationController intro;

  @override
  Widget build(BuildContext context) {
    final big = compact ? 76.0 : 132.0;
    final lineLift = compact ? 10.0 : 16.0;

    final curve = CurvedAnimation(parent: intro, curve: Curves.easeOutCubic);

    return AnimatedBuilder(
      animation: curve,
      builder: (context, _) {
        final t = curve.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                _OutlineWord(text: 'ADEVO', size: big),
                Transform.translate(
                  offset: Offset(0, -lineLift),
                  child: _GradientWord(text: 'TRAINING', size: big),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _OutlineWord extends StatelessWidget {
  const _OutlineWord({required this.text, required this.size});
  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: size,
      fontWeight: FontWeight.w900,
      height: .92,
      letterSpacing: -3,
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4
        ..color = AppColors.text.withValues(alpha: .85),
    );
    return Text(text, style: style);
  }
}

class _GradientWord extends StatelessWidget {
  const _GradientWord({required this.text, required this.size});
  final String text;
  final double size;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (rect) => const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [AppColors.gold, AppColors.accent, Color(0xFFFF5A2E)],
        stops: [0.0, .55, 1.0],
      ).createShader(rect),
      child: Text(
        text,
        style: TextStyle(
          fontSize: size,
          fontWeight: FontWeight.w900,
          height: .92,
          letterSpacing: -3,
          color: Colors.white,
          shadows: [
            Shadow(
              color: AppColors.accent.withValues(alpha: .55),
              blurRadius: 38,
              offset: const Offset(0, 8),
            ),
          ],
        ),
      ),
    );
  }
}

class _Tagline extends StatelessWidget {
  const _Tagline({required this.compact, required this.intro});
  final bool compact;
  final AnimationController intro;

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(
      parent: intro,
      curve: const Interval(.25, 1, curve: Curves.easeOutCubic),
    );
    return AnimatedBuilder(
      animation: curve,
      builder: (context, _) {
        final t = curve.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 14),
            child: Text(
              'Train every server like your best captain.\nBuild outlet readiness in one demo flow.',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: compact ? 14 : 17,
                height: 1.45,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _TagPills extends StatelessWidget {
  const _TagPills({required this.intro});
  final AnimationController intro;

  static const _labels = [
    ('Scan Menu', Icons.document_scanner_rounded),
    ('AI Content', Icons.auto_awesome_rounded),
    ('Multilingual Support', Icons.record_voice_over_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: intro,
      builder: (context, _) {
        return Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var i = 0; i < _labels.length; i++)
              _animatedPill(i, _labels[i].$1, _labels[i].$2),
          ],
        );
      },
    );
  }

  Widget _animatedPill(int i, String label, IconData icon) {
    final start = (.35 + i * .08).clamp(0.0, .95);
    final curve = CurvedAnimation(
      parent: intro,
      curve: Interval(start, 1, curve: Curves.easeOutBack),
    );
    return AnimatedBuilder(
      animation: curve,
      builder: (context, _) {
        final t = curve.value;
        return Opacity(
          opacity: t.clamp(0, 1),
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 10),
            child: _TagPill(label: label, icon: icon),
          ),
        );
      },
    );
  }
}

class _TagPill extends StatelessWidget {
  const _TagPill({required this.label, required this.icon});
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: .85),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: AppColors.gold),
          const SizedBox(width: 7),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: .4,
            ),
          ),
        ],
      ),
    );
  }
}

class _AnimatedScreens extends StatelessWidget {
  const _AnimatedScreens({
    required this.drift,
    required this.intro,
    required this.compact,
  });
  final AnimationController drift;
  final AnimationController intro;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final height = compact ? 260.0 : 380.0;
    final width = compact ? 320.0 : 420.0;
    return SizedBox(
      width: width,
      height: height,
      child: AnimatedBuilder(
        animation: Listenable.merge([drift, intro]),
        builder: (context, _) {
          final introT = Curves.easeOutCubic.transform(intro.value);
          final cycle = drift.value * 2 * math.pi;
          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: 0,
                top: 30 + math.sin(cycle) * 8,
                child: _floatWrap(
                  introT,
                  delay: .1,
                  rotation: -.06 + math.sin(cycle) * .01,
                  child: _MockDashboard(width: width * .55),
                ),
              ),
              Positioned(
                right: 0,
                top: 0 + math.cos(cycle) * 10,
                child: _floatWrap(
                  introT,
                  delay: .25,
                  rotation: .07 + math.cos(cycle) * .01,
                  child: _MockQuiz(width: width * .55),
                ),
              ),
              Positioned(
                left: width * .18,
                bottom: 0 + math.sin(cycle + 1) * 6,
                child: _floatWrap(
                  introT,
                  delay: .4,
                  rotation: .02 + math.sin(cycle + 2) * .008,
                  child: _MockDish(width: width * .58),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _floatWrap(
    double introT, {
    required double delay,
    required double rotation,
    required Widget child,
  }) {
    final local = ((introT - delay) / (1 - delay)).clamp(0.0, 1.0);
    return Opacity(
      opacity: local,
      child: Transform.translate(
        offset: Offset(0, (1 - local) * 24),
        child: Transform.rotate(angle: rotation, child: child),
      ),
    );
  }
}

class _MockShell extends StatelessWidget {
  const _MockShell({required this.width, required this.child});
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.line),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .5),
            blurRadius: 32,
            offset: const Offset(0, 18),
          ),
          BoxShadow(
            color: AppColors.accent.withValues(alpha: .12),
            blurRadius: 40,
            spreadRadius: -8,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: child,
      ),
    );
  }
}

class _MockDish extends StatelessWidget {
  const _MockDish({required this.width});
  final double width;

  @override
  Widget build(BuildContext context) {
    return _MockShell(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: 16 / 11,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/dishes/dish-sushi.jpg', fit: BoxFit.cover),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: .65),
                      ],
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  bottom: 10,
                  right: 12,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '01 · DISH CARD',
                        style: TextStyle(
                          color: AppColors.gold,
                          fontSize: 8,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Aburi Salmon',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          _miniChip('Soy', AppColors.danger),
                          const SizedBox(width: 4),
                          _miniChip('Spice 2', AppColors.surface2),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _miniBar(.85, AppColors.accent),
                const SizedBox(height: 5),
                _miniBar(.55, AppColors.line),
                const SizedBox(height: 5),
                _miniBar(.7, AppColors.line),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .85),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 8,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _miniBar(double w, Color color) {
    return FractionallySizedBox(
      alignment: Alignment.centerLeft,
      widthFactor: w,
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(99),
        ),
      ),
    );
  }
}

class _MockQuiz extends StatelessWidget {
  const _MockQuiz({required this.width});
  final double width;

  @override
  Widget build(BuildContext context) {
    return _MockShell(
      width: width,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '02 · MINI QUIZ',
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 8,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.6,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Which allergen lives in tempura batter?',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 12),
            _option('Gluten', selected: true),
            const SizedBox(height: 6),
            _option('Dairy'),
            const SizedBox(height: 6),
            _option('Soy'),
            const SizedBox(height: 12),
            Row(
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  '+45 XP',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _option(String label, {bool selected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: selected
            ? AppColors.accent.withValues(alpha: .15)
            : AppColors.surface2,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: selected ? AppColors.accent : AppColors.line,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 14,
            height: 14,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? AppColors.accent : AppColors.muted,
                width: 2,
              ),
              color: selected ? AppColors.accent : Colors.transparent,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: selected ? AppColors.text : AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}

class _MockDashboard extends StatelessWidget {
  const _MockDashboard({required this.width});
  final double width;

  @override
  Widget build(BuildContext context) {
    return _MockShell(
      width: width,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              '03 · DASHBOARD',
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 8,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.6,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '91%',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: AppColors.gold,
                height: 1,
              ),
            ),
            const Text(
              'outlet ready',
              style: TextStyle(
                color: AppColors.muted,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _outlet('Mumbai BKC', .94, AppColors.success),
            const SizedBox(height: 7),
            _outlet('Delhi Saket', .82, AppColors.warning),
            const SizedBox(height: 7),
            _outlet('Bangalore Indi.', .68, AppColors.danger),
          ],
        ),
      ),
    );
  }

  Widget _outlet(String label, double v, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              '${(v * 100).round()}%',
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.w900,
                color: color,
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: v,
            minHeight: 4,
            color: color,
            backgroundColor: AppColors.surface2,
          ),
        ),
      ],
    );
  }
}

class _CtaRow extends StatelessWidget {
  const _CtaRow({
    required this.intro,
    required this.compact,
    required this.onManager,
    required this.onStaff,
  });
  final AnimationController intro;
  final bool compact;
  final VoidCallback onManager;
  final VoidCallback onStaff;

  @override
  Widget build(BuildContext context) {
    final curve = CurvedAnimation(
      parent: intro,
      curve: const Interval(.55, 1, curve: Curves.easeOutCubic),
    );
    final children = [
      _RoleAction(
        icon: Icons.admin_panel_settings_rounded,
        label: 'Manager',
        hint: 'Start demo flow',
        primary: true,
        onTap: onManager,
      ),
      _RoleAction(
        icon: Icons.school_rounded,
        label: 'Staff',
        hint: 'Jump to learning',
        onTap: onStaff,
      ),
    ];

    final layout = compact
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              children[0],
              const SizedBox(height: 10),
              children[1],
            ],
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              children[0],
              const SizedBox(width: 12),
              children[1],
            ],
          );

    return AnimatedBuilder(
      animation: curve,
      builder: (context, _) {
        final t = curve.value;
        return Opacity(
          opacity: t,
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 18),
            child: layout,
          ),
        );
      },
    );
  }
}

class _RoleAction extends StatelessWidget {
  const _RoleAction({
    required this.icon,
    required this.label,
    required this.hint,
    required this.onTap,
    this.primary = false,
  });
  final IconData icon;
  final String label;
  final String hint;
  final bool primary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final bg = primary ? AppColors.accent : AppColors.surface;
    final fg = primary ? Colors.black : AppColors.text;
    final hintColor = primary
        ? Colors.black.withValues(alpha: .72)
        : AppColors.muted;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: primary ? AppColors.accent : AppColors.line,
            ),
            boxShadow: primary
                ? [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: .35),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: fg, size: 20),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    hint.toUpperCase(),
                    style: TextStyle(
                      color: hintColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    label,
                    style: TextStyle(
                      color: fg,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 14),
              Icon(Icons.arrow_forward_rounded, color: fg, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
