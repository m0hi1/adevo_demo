import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/app_state.dart';
import '../../core/demo_data.dart';
import '../../core/models.dart';
import '../../core/theme.dart';
import '../../features/dashboard/manager_dashboard_screen.dart';
import '../../features/dish_detail/dish_detail_sheet.dart';
import '../../features/staff/staff_learning_screen.dart';
import '../../shared/widgets.dart';

class ManagerFlowScreen extends StatelessWidget {
  const ManagerFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    final pages = [
      const UploadStep(),
      const ExtractionStep(),
      const ApprovalStep(),
      const GenerationStep(),
      const ManagerDashboardScreen(embed: true),
    ];

    return Obx(
      () => DemoShell(
        drawer: DemoDrawer(
          onHome: () => Navigator.of(
            context,
            rootNavigator: true,
          ).popUntil((route) => route.isFirst),
          onManager: () => state.goToStep(0),
          onStaff: () => Navigator.of(
            context,
            rootNavigator: true,
          ).popUntil((route) => route.isFirst),
          onSequenceTap: state.goToStep,
        ),
        bottom: _BottomNav(
          activeIndex: state.managerStep.value >= 4 ? 2 : 1,
          onHome: () => Navigator.of(
            context,
            rootNavigator: true,
          ).popUntil((route) => route.isFirst),
          onScan: () => state.goToStep(0),
          onDashboard: () => state.goToStep(4),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _TopBar(step: state.managerStep.value),
              const SizedBox(height: 16),
              Expanded(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 420),
                  child: pages[state.managerStep.value],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.step});
  final int step;

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    const labels = ['Upload', 'Scan', 'Approve', 'Build', 'Insights'];
    return GlassCard(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        children: [
          Builder(
            builder: (context) => IconButton(
              onPressed: () => Scaffold.of(context).openDrawer(),
              icon: const Icon(Icons.menu_rounded),
            ),
          ),
          const SizedBox(width: 4),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Adevo Demo',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                ),
                // Text(
                //   'Hospitality AI · sample outlet',
                //   style: TextStyle(color: AppColors.muted, fontSize: 12),
                // ),
              ],
            ),
          ),
          for (var i = 0; i < labels.length; i++)
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => state.goToStep(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: EdgeInsets.symmetric(
                      horizontal: i == step ? 10 : 8,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: i <= step ? AppColors.accent : AppColors.surface2,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      children: [
                        Text(
                          '${i + 1}',
                          style: TextStyle(
                            fontSize: 11,
                            color: i <= step ? Colors.black : AppColors.muted,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        if (i == step) ...[
                          const SizedBox(width: 6),
                          Text(
                            labels[i],
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class UploadStep extends StatelessWidget {
  const UploadStep({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760;
        final copy = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionLabel('01 · Menu upload'),
            const SizedBox(height: 10),
            Text(
              'Turn today\'s paper menu into tomorrow\'s staff coach.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: compact ? 30 : 42,
                height: .95,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Upload a menu photo or PDF. The demo uses Adevo sample content, then simulates OCR, allergen detection, pronunciation, pairings, and training generation.',
              style: TextStyle(
                color: AppColors.muted,
                height: 1.45,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: AccentButton(
                label: 'Scan menu',
                icon: Icons.document_scanner_rounded,
                onPressed: state.nextManagerStep,
              ),
            ),
          ],
        );
        final preview = GlassCard(
          padding: const EdgeInsets.all(10),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/source/menu-scan.jpg',
                  height: compact ? 330 : 500,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: .08),
                        Colors.black.withValues(alpha: .10),
                        Colors.black.withValues(alpha: .72),
                      ],
                    ),
                  ),
                ),
              ),
              const Positioned(
                left: 18,
                right: 18,
                bottom: 18,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SectionLabel('menu_autumn_v2.pdf'),
                          SizedBox(height: 5),
                          Text(
                            'Tasting menu · sample',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Pill('PDF · 14 dishes'),
                  ],
                ),
              ),
              Positioned(
                left: 10,
                right: 10,
                top: compact ? 130 : 210,
                child: Container(
                  height: 2,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: .9),
                        blurRadius: 18,
                        spreadRadius: 3,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
        if (compact) {
          return ListView(
            children: [copy, const SizedBox(height: 18), preview],
          );
        }
        return Row(
          children: [
            Expanded(child: copy),
            const SizedBox(width: 24),
            Expanded(child: preview),
          ],
        );
      },
    );
  }
}

class ExtractionStep extends StatefulWidget {
  const ExtractionStep({super.key});

  @override
  State<ExtractionStep> createState() => _ExtractionStepState();
}

class _ExtractionStepState extends State<ExtractionStep> {
  double progress = 0;
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(milliseconds: 220), (_) {
      if (!mounted) return;
      setState(() => progress = (progress + .08).clamp(0, 1));
      if (progress >= 1) timer?.cancel();
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    final visible = (demoDishes.length * progress)
        .ceil()
        .clamp(1, demoDishes.length)
        .toInt();
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760;
        final scanner = GlassCard(
          padding: const EdgeInsets.all(10),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Image.asset(
                  'assets/source/menu-scan.jpg',
                  height: compact ? 260 : 430,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    color: Colors.black.withValues(alpha: .24),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                top: 24 + (compact ? 190 : 330) * progress,
                child: Container(
                  height: 3,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.accent.withValues(alpha: .9),
                        blurRadius: 22,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                left: 18,
                right: 18,
                bottom: 18,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionLabel('OCR + menu intelligence'),
                    const SizedBox(height: 8),
                    Text(
                      '${(progress * 100).round()}% scanned',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        height: .9,
                      ),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 7,
                      color: AppColors.accent,
                      backgroundColor: Colors.white.withValues(alpha: .18),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
        final output = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionLabel('02 · AI extraction active'),
            const SizedBox(height: 10),
            Text(
              'AI is building rich staff-ready dish knowledge. Review it before approval.',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontSize: compact ? 28 : 36,
                height: .96,
              ),
            ),
            const SizedBox(height: 16),
            ...demoDishes
                .take(visible)
                .map((dish) => _ExtractedDish(dish: dish)),
            const SizedBox(height: 12),
            const _RecipeTrainingCard(),
            const SizedBox(height: 12),
            if (progress >= 1)
              Row(
                children: [
                  Expanded(
                    child: AccentButton(
                      label: 'Review AI output',
                      icon: Icons.fact_check_rounded,
                      onPressed: state.nextManagerStep,
                    ),
                  ),
                ],
              ),
          ],
        );
        if (compact) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [scanner, const SizedBox(height: 16), output],
            ),
          );
        }
        return Row(
          children: [
            Expanded(child: scanner),
            const SizedBox(width: 18),
            Expanded(child: SingleChildScrollView(child: output)),
          ],
        );
      },
    );
  }
}

class _ExtractedDish extends StatelessWidget {
  const _ExtractedDish({required this.dish});
  final Dish dish;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GlassCard(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                dish.image,
                width: 88,
                height: 88,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${dish.code} · ${(dish.confidence * 100).round()}% confidence',
                    style: const TextStyle(
                      color: AppColors.accent,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    dish.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 16,
                      height: 1,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      ...dish.allergens.map(
                        (a) => Pill(a, color: AppColors.danger),
                      ),
                      Pill(dish.cuisine),
                    ],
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

class _RecipeTrainingCard extends StatelessWidget {
  const _RecipeTrainingCard();

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionLabel('Recipe section'),
          const SizedBox(height: 8),
          Text(
            'Training module: recipe flow',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontSize: 22,
              height: 1,
              letterSpacing: -.2,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Use the dish prep notes to coach the team on sequence, plating, and service timing.',
            style: TextStyle(
              color: AppColors.muted,
              height: 1.45,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              Pill('1. Read prep'),
              Pill('2. Stage ingredients'),
              Pill('3. Plate & explain'),
              Pill('4. Check allergens'),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.line),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Module focus',
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.4,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Prep sequence, line check, guest explanation, and service confidence.',
                  style: TextStyle(
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ApprovalStep extends StatelessWidget {
  const ApprovalStep({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    return Obx(() {
      final approvedCount = state.approved.length;
      final total = demoDishes.length;
      return LayoutBuilder(
        builder: (context, constraints) {
          final cols = constraints.maxWidth < 640
              ? 1
              : constraints.maxWidth < 1000
              ? 2
              : 3;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _ApprovalHeader(approvedCount: approvedCount, total: total),
              const SizedBox(height: 18),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.only(bottom: 12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: cols,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: cols == 1 ? 1.45 : 0.82,
                  ),
                  itemCount: demoDishes.length,
                  itemBuilder: (_, i) {
                    final dish = demoDishes[i];
                    return _DishApprovalCard(
                      dish: dish,
                      approved: state.approved.contains(dish.id),
                      onTap: () {
                        state.selectDish(i);
                        DishDetailSheet.open(context, dish);
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: AccentButton(
                      label: 'Generate staff training',
                      icon: Icons.auto_awesome_rounded,
                      onPressed: state.nextManagerStep,
                    ),
                  ),
                ],
              ),
            ],
          );
        },
      );
    });
  }
}

class _ApprovalHeader extends StatelessWidget {
  const _ApprovalHeader({required this.approvedCount, required this.total});
  final int approvedCount;
  final int total;

  @override
  Widget build(BuildContext context) {
    final pct = total == 0 ? 0.0 : approvedCount / total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionLabel('03 · approval'),
        const SizedBox(height: 8),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                'AI assists. Humans approve.',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 28,
                  height: 1,
                  letterSpacing: -.4,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: AppColors.line),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.verified_rounded,
                    size: 14,
                    color: AppColors.success,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '$approvedCount / $total',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .3,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: pct,
            minHeight: 4,
            color: AppColors.accent,
            backgroundColor: AppColors.surface2,
          ),
        ),
      ],
    );
  }
}

class _DishApprovalCard extends StatelessWidget {
  const _DishApprovalCard({
    required this.dish,
    required this.approved,
    required this.onTap,
  });
  final Dish dish;
  final bool approved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: approved
                  ? AppColors.success.withValues(alpha: .6)
                  : AppColors.line,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .35),
                blurRadius: 22,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(dish.image, fit: BoxFit.cover),
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: .15),
                          Colors.black.withValues(alpha: .25),
                          Colors.black.withValues(alpha: .88),
                        ],
                        stops: const [0, .4, 1],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  left: 12,
                  right: 12,
                  top: 12,
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: .55),
                          borderRadius: BorderRadius.circular(99),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: .14),
                          ),
                        ),
                        child: Text(
                          dish.code,
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.6,
                          ),
                        ),
                      ),
                      const Spacer(),
                      _StatusBadge(approved: approved),
                    ],
                  ),
                ),
                Positioned(
                  left: 14,
                  right: 14,
                  bottom: 14,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        dish.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          height: 1.05,
                          letterSpacing: -.3,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        dish.cuisine,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: .3,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 5,
                        runSpacing: 5,
                        children: [
                          for (final a in dish.allergens.take(3))
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.danger.withValues(alpha: .92),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                a,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          if (dish.allergens.length > 3)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 7,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: .14),
                                borderRadius: BorderRadius.circular(99),
                              ),
                              child: Text(
                                '+${dish.allergens.length - 3}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.approved});
  final bool approved;
  @override
  Widget build(BuildContext context) {
    final color = approved ? AppColors.success : AppColors.warning;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .92),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            approved ? Icons.verified_rounded : Icons.pending_rounded,
            size: 11,
            color: Colors.black,
          ),
          const SizedBox(width: 4),
          Text(
            approved ? 'APPROVED' : 'PENDING',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class GenerationStep extends StatelessWidget {
  const GenerationStep({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    return ListView(
      children: [
        const SectionLabel('04 · Auto training generation'),
        const SizedBox(height: 10),
        Text(
          'Staff modules are ready for service.',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontSize: 32),
        ),
        const SizedBox(height: 18),
        GlassCard(
          child: Column(
            children: [
              const Icon(
                Icons.auto_awesome_rounded,
                color: AppColors.accent,
                size: 54,
              ),
              const SizedBox(height: 12),
              const Text(
                'Generated 5 dish cards, 5 micro-lessons, 10 quiz questions, pronunciation prompts, and Hindi translations.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.muted, height: 1.45),
              ),
              const SizedBox(height: 18),
              GridView.count(
                crossAxisCount: MediaQuery.sizeOf(context).width < 700 ? 1 : 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1.7,
                children: const [
                  _GeneratedCard(
                    icon: Icons.style_rounded,
                    label: 'Dish Cards',
                    value: '5',
                  ),
                  _GeneratedCard(
                    icon: Icons.quiz_rounded,
                    label: 'Scenario Quizzes',
                    value: '10',
                  ),
                  _GeneratedCard(
                    icon: Icons.chat_rounded,
                    label: 'WhatsApp Lessons',
                    value: 'Ready',
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: AccentButton(
                      label: 'Open staff app',
                      icon: Icons.school_rounded,
                      onPressed: () =>
                          Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(
                              builder: (_) => const StaffLearningScreen(),
                            ),
                          ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: AccentButton(
                      label: 'Show analytics',
                      icon: Icons.insights_rounded,
                      onPressed: state.nextManagerStep,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GeneratedCard extends StatelessWidget {
  const _GeneratedCard({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: AppColors.accent),
          Text(
            value,
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(fontSize: 26),
          ),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.muted,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomNav extends StatefulWidget {
  const _BottomNav({
    required this.activeIndex,
    required this.onHome,
    required this.onScan,
    required this.onDashboard,
  });

  final int activeIndex;
  final VoidCallback onHome;
  final VoidCallback onScan;
  final VoidCallback onDashboard;

  @override
  State<_BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<_BottomNav>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late Animation<double> _pos;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _pos = AlwaysStoppedAnimation(widget.activeIndex.toDouble());
  }

  @override
  void didUpdateWidget(covariant _BottomNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.activeIndex != widget.activeIndex) {
      _pos = Tween<double>(
        begin: oldWidget.activeIndex.toDouble(),
        end: widget.activeIndex.toDouble(),
      ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = <_NavItemSpec>[
      _NavItemSpec(Icons.home_rounded, 'Home', widget.onHome),
      _NavItemSpec(Icons.document_scanner_rounded, 'Scan', widget.onScan),
      _NavItemSpec(Icons.dashboard_rounded, 'Insights', widget.onDashboard),
    ];

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
        child: SizedBox(
          height: 92,
          child: AnimatedBuilder(
            animation: _pos,
            builder: (context, _) {
              return LayoutBuilder(
                builder: (context, constraints) {
                  final w = constraints.maxWidth;
                  final slotW = w / items.length;
                  final pos = _pos.value;
                  final activeCenter = slotW * pos + slotW / 2;
                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 64,
                        child: CustomPaint(
                          painter: _NotchPainter(
                            notchX: activeCenter,
                            color: AppColors.surface,
                            border: AppColors.line,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        height: 64,
                        child: Row(
                          children: [
                            for (var i = 0; i < items.length; i++)
                              Expanded(
                                child: _NavSlot(
                                  item: items[i],
                                  active: i == widget.activeIndex,
                                  fadeProgress: (1 - (pos - i).abs()).clamp(
                                    0.0,
                                    1.0,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: activeCenter - 30,
                        top: 0,
                        child: _FloatingActive(
                          icon: items[widget.activeIndex].icon,
                          onTap: items[widget.activeIndex].onTap,
                        ),
                      ),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}

class _NavItemSpec {
  const _NavItemSpec(this.icon, this.label, this.onTap);
  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

class _NavSlot extends StatelessWidget {
  const _NavSlot({
    required this.item,
    required this.active,
    required this.fadeProgress,
  });
  final _NavItemSpec item;
  final bool active;
  final double fadeProgress;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: item.onTap,
      child: Opacity(
        opacity: 1 - fadeProgress,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, color: AppColors.muted, size: 22),
            const SizedBox(height: 4),
            Text(
              item.label,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: .4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FloatingActive extends StatelessWidget {
  const _FloatingActive({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.gold, AppColors.accent, Color(0xFFFF5A2E)],
          ),
          border: Border.all(color: AppColors.bg, width: 4),
          boxShadow: [
            BoxShadow(
              color: AppColors.accent.withValues(alpha: .45),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Icon(icon, color: Colors.black, size: 26),
      ),
    );
  }
}

class _NotchPainter extends CustomPainter {
  _NotchPainter({
    required this.notchX,
    required this.color,
    required this.border,
  });
  final double notchX;
  final Color color;
  final Color border;

  @override
  void paint(Canvas canvas, Size size) {
    const r = 26.0;
    const notchR = 36.0;
    const flare = 14.0;

    final leftEntry = (notchX - notchR - flare).clamp(r, size.width - r);
    final rightExit = (notchX + notchR + flare).clamp(r, size.width - r);

    final path = Path()
      ..moveTo(0, r)
      ..quadraticBezierTo(0, 0, r, 0)
      ..lineTo(leftEntry, 0)
      ..cubicTo(
        notchX - notchR + 2,
        0,
        notchX - notchR + 4,
        notchR,
        notchX,
        notchR,
      )
      ..cubicTo(
        notchX + notchR - 4,
        notchR,
        notchX + notchR - 2,
        0,
        rightExit,
        0,
      )
      ..lineTo(size.width - r, 0)
      ..quadraticBezierTo(size.width, 0, size.width, r)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawShadow(path, Colors.black, 18, false);

    canvas.drawPath(path, Paint()..color = color);
    canvas.drawPath(
      path,
      Paint()
        ..color = border
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1,
    );
  }

  @override
  bool shouldRepaint(_NotchPainter old) =>
      old.notchX != notchX || old.color != color || old.border != border;
}
