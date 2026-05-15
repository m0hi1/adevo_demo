import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/app_state.dart';
import '../../core/models.dart';
import '../../core/theme.dart';

enum DishDetailMode { manager, staff }

class DishDetailSheet extends StatelessWidget {
  const DishDetailSheet({
    super.key,
    required this.dish,
    this.mode = DishDetailMode.manager,
  });
  final Dish dish;
  final DishDetailMode mode;

  static Future<void> open(
    BuildContext context,
    Dish dish, {
    DishDetailMode mode = DishDetailMode.manager,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: .58),
      useSafeArea: true,
      builder: (_) => DishDetailSheet(dish: dish, mode: mode),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    return FractionallySizedBox(
      heightFactor: .94,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.bg.withValues(alpha: .96),
              border: Border(
                top: BorderSide(color: AppColors.line, width: 1),
              ),
            ),
            child: Stack(
              children: [
                CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(child: _Hero(dish: dish)),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(22, 24, 22, 140),
                      sliver: SliverList.list(
                        children: [
                          _PronunciationCard(dish: dish),
                          const SizedBox(height: 22),
                          _QuickAttrs(dish: dish),
                          const SizedBox(height: 22),
                          _DietRow(dish: dish),
                          const SizedBox(height: 22),
                          _AllergenRow(dish: dish),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            eyebrow: '01 · COMPOSITION',
                            title: 'Ingredients',
                          ),
                          const SizedBox(height: 12),
                          _IngredientGrid(items: dish.ingredients),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            eyebrow: '02 · STORY',
                            title: 'Origin',
                          ),
                          const SizedBox(height: 10),
                          _BodyText(dish.origin),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            eyebrow: '03 · GUEST VOICE',
                            title: 'How to explain it',
                          ),
                          const SizedBox(height: 10),
                          _Quote(text: dish.guestExplain),
                          const SizedBox(height: 16),
                          _BodyText(dish.hindiExplain, muted: false),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            eyebrow: '04 · ELEVATION',
                            title: 'Pairing',
                          ),
                          const SizedBox(height: 10),
                          _PairingCard(text: dish.pairing),
                          const SizedBox(height: 28),
                          _SectionHeader(
                            eyebrow: '05 · ON THE FLOOR',
                            title: 'Service tips',
                          ),
                          const SizedBox(height: 12),
                          for (var i = 0; i < dish.serviceTips.length; i++)
                            _TipRow(index: i + 1, text: dish.serviceTips[i]),
                          const SizedBox(height: 32),
                          const _Divider(),
                          const SizedBox(height: 28),
                          _TrainingHeader(mode: mode),
                          const SizedBox(height: 18),
                          _KnowledgeCard(dish: dish),
                          const SizedBox(height: 14),
                          _RecipeCard(dish: dish),
                          const SizedBox(height: 14),
                          _MicroLearning(dish: dish),
                          const SizedBox(height: 14),
                          _ScenarioCard(dish: dish),
                          const SizedBox(height: 14),
                          const _QuizPack(),
                          const SizedBox(height: 14),
                          const _Flashcards(),
                          const SizedBox(height: 14),
                          _DailyFeed(dish: dish),
                        ],
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Obx(
                    () => mode == DishDetailMode.staff
                        ? _StaffFooter(
                            completed: state.completed.contains(dish.id),
                            onToggle: () => state.toggleCompletion(dish.id),
                          )
                        : _Footer(
                            dish: dish,
                            approved: state.approved.contains(dish.id),
                            onToggle: () => state.toggleApproval(dish.id),
                          ),
                  ),
                ),
                Positioned(
                  top: 14,
                  right: 14,
                  child: _CloseButton(
                    onTap: () => Navigator.of(context).pop(),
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

class _Hero extends StatelessWidget {
  const _Hero({required this.dish});
  final Dish dish;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 16 / 11,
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
                  Colors.black.withValues(alpha: .35),
                  AppColors.bg.withValues(alpha: .98),
                ],
                stops: const [0.0, .55, 1],
              ),
            ),
          ),
        ),
        const Positioned(
          left: 0,
          right: 0,
          top: 6,
          child: Center(child: _Grip()),
        ),
        Positioned(
          left: 22,
          right: 22,
          bottom: 22,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _MiniPill(label: dish.code, color: AppColors.gold),
                  const SizedBox(width: 8),
                  _MiniPill(
                    label: '${(dish.confidence * 100).round()}% AI',
                    color: AppColors.accent,
                  ),
                  const Spacer(),
                  _SpiceMeter(level: dish.spice),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                dish.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  height: 1.02,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -.6,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${dish.category} · ${dish.cuisine}',
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: .3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Grip extends StatelessWidget {
  const _Grip();
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 46,
      height: 4,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .45),
        borderRadius: BorderRadius.circular(99),
      ),
    );
  }
}

class _MiniPill extends StatelessWidget {
  const _MiniPill({required this.label, required this.color});
  final String label;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .15),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: .55)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 9,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.4,
        ),
      ),
    );
  }
}

class _SpiceMeter extends StatelessWidget {
  const _SpiceMeter({required this.level});
  final int level;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (i) {
        final on = i < level;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 1.5),
          child: Icon(
            Icons.local_fire_department_rounded,
            size: 16,
            color: on ? AppColors.danger : AppColors.line,
          ),
        );
      }),
    );
  }
}

class _CloseButton extends StatelessWidget {
  const _CloseButton({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(99),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: .55),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: .14)),
          ),
          child: const Icon(
            Icons.close_rounded,
            size: 18,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

class _PronunciationCard extends StatelessWidget {
  const _PronunciationCard({required this.dish});
  final Dish dish;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          _PlayButton(),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PRONUNCIATION',
                  style: TextStyle(
                    color: AppColors.gold,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  dish.pronunciation,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                    height: 1,
                    letterSpacing: -.3,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dish.hindi,
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 14,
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

class _PlayButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.gold, AppColors.accent],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: .45),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: const Icon(Icons.play_arrow_rounded, color: Colors.black, size: 26),
    );
  }
}

class _QuickAttrs extends StatelessWidget {
  const _QuickAttrs({required this.dish});
  final Dish dish;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _Attr(label: 'PREPARATION', value: dish.prep),
        ),
      ],
    );
  }
}

class _Attr extends StatelessWidget {
  const _Attr({required this.label, required this.value});
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 9,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.8,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}

class _DietRow extends StatelessWidget {
  const _DietRow({required this.dish});
  final Dish dish;
  @override
  Widget build(BuildContext context) {
    final chips = <_DietChip>[
      _DietChip(
        label: dish.vegetarian ? 'Vegetarian' : 'Non-Veg',
        color: dish.vegetarian ? AppColors.success : AppColors.danger,
        icon: dish.vegetarian
            ? Icons.eco_rounded
            : Icons.set_meal_rounded,
        active: true,
      ),
      _DietChip(
        label: 'Vegan',
        color: AppColors.matcha,
        icon: Icons.spa_rounded,
        active: dish.vegan,
      ),
      _DietChip(
        label: 'Jain',
        color: AppColors.gold,
        icon: Icons.brightness_low_rounded,
        active: dish.jain,
      ),
      _DietChip(
        label: 'Gluten-free',
        color: AppColors.warning,
        icon: Icons.grain_rounded,
        active: dish.glutenFree,
      ),
    ];
    return Wrap(spacing: 8, runSpacing: 8, children: chips);
  }
}

class _DietChip extends StatelessWidget {
  const _DietChip({
    required this.label,
    required this.color,
    required this.icon,
    required this.active,
  });
  final String label;
  final Color color;
  final IconData icon;
  final bool active;
  @override
  Widget build(BuildContext context) {
    final c = active ? color : AppColors.muted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: active
            ? color.withValues(alpha: .14)
            : AppColors.surface,
        borderRadius: BorderRadius.circular(99),
        border: Border.all(
          color: active ? color.withValues(alpha: .65) : AppColors.line,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: c),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: active ? AppColors.text : AppColors.muted,
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: .3,
            ),
          ),
          if (!active) ...[
            const SizedBox(width: 6),
            Icon(Icons.close_rounded, size: 11, color: AppColors.muted),
          ],
        ],
      ),
    );
  }
}

class _AllergenRow extends StatelessWidget {
  const _AllergenRow({required this.dish});
  final Dish dish;
  @override
  Widget build(BuildContext context) {
    if (dish.allergens.isEmpty) {
      return const SizedBox.shrink();
    }
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.danger.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.danger.withValues(alpha: .35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.warning_amber_rounded,
            color: AppColors.danger,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'CONTAINS ALLERGENS',
                  style: TextStyle(
                    color: AppColors.danger,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.8,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final a in dish.allergens)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.danger,
                          borderRadius: BorderRadius.circular(99),
                        ),
                        child: Text(
                          a,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: .4,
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
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.eyebrow, required this.title});
  final String eyebrow;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          eyebrow,
          style: const TextStyle(
            color: AppColors.gold,
            fontSize: 9,
            fontWeight: FontWeight.w900,
            letterSpacing: 2.2,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            letterSpacing: -.4,
            height: 1,
          ),
        ),
      ],
    );
  }
}

class _BodyText extends StatelessWidget {
  const _BodyText(this.text, {this.muted = true});
  final String text;
  final bool muted;
  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: muted ? AppColors.muted : AppColors.text,
        fontSize: 14,
        height: 1.55,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}

class _Quote extends StatelessWidget {
  const _Quote({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.line),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(width: 3, color: AppColors.gold),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                  child: Text(
                    '"$text"',
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 15,
                      height: 1.5,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PairingCard extends StatelessWidget {
  const _PairingCard({required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.wine_bar_rounded,
            color: AppColors.gold,
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IngredientGrid extends StatelessWidget {
  const _IngredientGrid({required this.items});
  final List<String> items;
  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final item in items)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.line),
            ),
            child: Text(
              item,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
      ],
    );
  }
}

class _TipRow extends StatelessWidget {
  const _TipRow({required this.index, required this.text});
  final int index;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.gold.withValues(alpha: .15),
              border: Border.all(color: AppColors.gold.withValues(alpha: .5)),
            ),
            child: Text(
              '$index',
              style: const TextStyle(
                color: AppColors.gold,
                fontSize: 10,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                text,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 13,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();
  @override
  Widget build(BuildContext context) {
    return Container(height: 1, color: AppColors.line);
  }
}

class _TrainingHeader extends StatelessWidget {
  const _TrainingHeader({required this.mode});
  final DishDetailMode mode;

  @override
  Widget build(BuildContext context) {
    final isStaff = mode == DishDetailMode.staff;
    final badgeColor = isStaff ? AppColors.gold : AppColors.accent;
    final badgeIcon = isStaff
        ? Icons.school_rounded
        : Icons.auto_awesome_rounded;
    final badgeLabel = isStaff ? 'LEARNING MODULE' : 'AUTO-GENERATED';
    final title = isStaff ? 'Your training pack' : 'Staff training pack';
    final subtitle = isStaff
        ? 'Tap through, practice, and mark as complete.'
        : 'Ready to push to floor staff via WhatsApp.';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: badgeColor.withValues(alpha: .15),
                borderRadius: BorderRadius.circular(99),
                border: Border.all(color: badgeColor.withValues(alpha: .6)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(badgeIcon, color: badgeColor, size: 12),
                  const SizedBox(width: 5),
                  Text(
                    badgeLabel,
                    style: TextStyle(
                      color: badgeColor,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w900,
            height: 1,
            letterSpacing: -.5,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.muted,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.icon,
    required this.eyebrow,
    required this.title,
    required this.child,
    this.meta,
  });
  final IconData icon;
  final String eyebrow;
  final String title;
  final Widget child;
  final String? meta;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.surface2,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.line),
                ),
                child: Icon(icon, size: 16, color: AppColors.gold),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      eyebrow,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.6,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
              if (meta != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface2,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Text(
                    meta!,
                    style: const TextStyle(
                      color: AppColors.muted,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .8,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

class _KnowledgeCard extends StatelessWidget {
  const _KnowledgeCard({required this.dish});
  final Dish dish;
  @override
  Widget build(BuildContext context) {
    return _ModuleCard(
      icon: Icons.style_rounded,
      eyebrow: 'TRAINING · 01',
      title: 'Dish knowledge card',
      meta: '1 CARD',
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              dish.image,
              width: 76,
              height: 76,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dish.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                    height: 1.1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  dish.pronunciation,
                  style: const TextStyle(
                    color: AppColors.gold,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 4,
                  runSpacing: 4,
                  children: [
                    for (final a in dish.allergens.take(3))
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.danger.withValues(alpha: .85),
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
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RecipeCard extends StatelessWidget {
  const _RecipeCard({required this.dish});
  final Dish dish;

  @override
  Widget build(BuildContext context) {
    final prep = dish.prep.trim();
    final steps = const [
      'Read prep notes',
      'Stage ingredients',
      'Plate & explain',
      'Check allergens',
    ];
    return _ModuleCard(
      icon: Icons.restaurant_menu_rounded,
      eyebrow: 'TRAINING · 02',
      title: 'Recipe & prep flow',
      meta: '${dish.ingredients.length} ITEMS',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (prep.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              decoration: BoxDecoration(
                color: AppColors.surface2,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.line),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PREP NOTES',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.6,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    prep,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.45,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (var i = 0; i < steps.length; i++)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.surface2,
                    borderRadius: BorderRadius.circular(99),
                    border: Border.all(color: AppColors.line),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 16,
                        height: 16,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.gold.withValues(alpha: .18),
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: .55),
                          ),
                        ),
                        child: Text(
                          '${i + 1}',
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        steps[i],
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MicroLearning extends StatelessWidget {
  const _MicroLearning({required this.dish});
  final Dish dish;
  @override
  Widget build(BuildContext context) {
    final bullets = [
      'How to describe ${dish.name.split(' ').first} in one line',
      'When to mention allergens',
      'Best pairing to upsell',
    ];
    return _ModuleCard(
      icon: Icons.school_rounded,
      eyebrow: 'TRAINING · 03',
      title: 'Micro learning',
      meta: '2 MIN',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final b in bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6),
                    child: Icon(
                      Icons.circle,
                      size: 5,
                      color: AppColors.gold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      b,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 12,
                        height: 1.45,
                        fontWeight: FontWeight.w500,
                      ),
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

class _ScenarioCard extends StatelessWidget {
  const _ScenarioCard({required this.dish});
  final Dish dish;
  @override
  Widget build(BuildContext context) {
    return _ModuleCard(
      icon: Icons.chat_bubble_rounded,
      eyebrow: 'TRAINING · 04',
      title: 'Scenario simulation',
      meta: 'ROLEPLAY',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: AppColors.surface2,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.line),
                ),
                child: const Icon(
                  Icons.person_rounded,
                  size: 14,
                  color: AppColors.muted,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  decoration: BoxDecoration(
                    color: AppColors.surface2,
                    borderRadius: BorderRadius.circular(12).copyWith(
                      topLeft: const Radius.circular(2),
                    ),
                  ),
                  child: Text(
                    dish.scenario,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Practice response',
                  style: TextStyle(
                    color: AppColors.accent,
                    fontSize: 12,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(width: 4),
                Icon(
                  Icons.arrow_forward_rounded,
                  size: 14,
                  color: AppColors.accent,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizPack extends StatelessWidget {
  const _QuizPack();
  @override
  Widget build(BuildContext context) {
    return _ModuleCard(
      icon: Icons.quiz_rounded,
      eyebrow: 'TRAINING · 05',
      title: 'Quiz pack',
      meta: '10 Q',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: const [
          _QuizChip(
            icon: Icons.format_list_bulleted_rounded,
            label: 'MCQ',
            count: '6',
          ),
          _QuizChip(
            icon: Icons.image_rounded,
            label: 'Image-based',
            count: '2',
          ),
          _QuizChip(
            icon: Icons.graphic_eq_rounded,
            label: 'Pronunciation',
            count: '2',
          ),
        ],
      ),
    );
  }
}

class _QuizChip extends StatelessWidget {
  const _QuizChip({
    required this.icon,
    required this.label,
    required this.count,
  });
  final IconData icon;
  final String label;
  final String count;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(10),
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
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(99),
            ),
            child: Text(
              count,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 9,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Flashcards extends StatelessWidget {
  const _Flashcards();
  @override
  Widget build(BuildContext context) {
    return _ModuleCard(
      icon: Icons.layers_rounded,
      eyebrow: 'TRAINING · 06',
      title: 'Flashcards',
      meta: '8 CARDS',
      child: SizedBox(
        height: 38,
        child: Stack(
          children: List.generate(4, (i) {
            return Positioned(
              left: i * 18.0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 60,
                decoration: BoxDecoration(
                  color: AppColors.surface2,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.line),
                ),
                alignment: Alignment.center,
                child: Text(
                  '${i + 1}',
                  style: TextStyle(
                    color: i == 0 ? AppColors.gold : AppColors.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _DailyFeed extends StatelessWidget {
  const _DailyFeed({required this.dish});
  final Dish dish;
  @override
  Widget build(BuildContext context) {
    return _ModuleCard(
      icon: Icons.calendar_today_rounded,
      eyebrow: 'TRAINING · 07',
      title: 'Daily learning feed',
      meta: '3 DAYS',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _feedRow(
            day: 'MON',
            text: 'Pronounce ${dish.name.split(' ').first} with a guest.',
          ),
          _feedRow(
            day: 'TUE',
            text: 'Allergen drill — name ${dish.allergens.length} in 5s.',
          ),
          _feedRow(
            day: 'WED',
            text: 'Upsell the pairing: ${dish.pairing}.',
          ),
        ],
      ),
    );
  }

  Widget _feedRow({required String day, required String text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.surface2,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: AppColors.line),
            ),
            child: Text(
              day,
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({
    required this.dish,
    required this.approved,
    required this.onToggle,
  });
  final Dish dish;
  final bool approved;
  final VoidCallback onToggle;
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () {
                    onToggle();
                    Get.snackbar(
                      approved ? 'Approval removed' : 'Dish approved',
                      approved
                          ? '${dish.name} moved back to pending.'
                          : '${dish.name} is ready for staff training.',
                      snackPosition: SnackPosition.BOTTOM,
                      duration: const Duration(milliseconds: 1400),
                    );
                  },
                  icon: Icon(
                    approved ? Icons.verified_rounded : Icons.check_rounded,
                    size: 18,
                  ),
                  label: Text(approved ? 'Approved' : 'Approve dish'),
                  style: FilledButton.styleFrom(
                    backgroundColor: approved
                        ? AppColors.success
                        : AppColors.accent,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    textStyle: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .3,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              OutlinedButton.icon(
                onPressed: () => Get.snackbar(
                  'Edit dish',
                  'Inline editor for ${dish.name} — coming in the next pass.',
                  snackPosition: SnackPosition.BOTTOM,
                  duration: const Duration(milliseconds: 1400),
                ),
                icon: const Icon(Icons.edit_note_rounded, size: 18),
                label: const Text('Edit'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StaffFooter extends StatelessWidget {
  const _StaffFooter({required this.completed, required this.onToggle});
  final bool completed;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
          child: FilledButton.icon(
            onPressed: onToggle,
            icon: Icon(
              completed
                  ? Icons.task_alt_rounded
                  : Icons.check_circle_outline_rounded,
              size: 18,
            ),
            label: Text(completed ? 'Completed · +45 XP' : 'Mark as Complete'),
            style: FilledButton.styleFrom(
              backgroundColor: completed
                  ? AppColors.success
                  : AppColors.accent,
              foregroundColor: Colors.black,
              minimumSize: const Size.fromHeight(48),
              padding: const EdgeInsets.symmetric(vertical: 14),
              textStyle: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w900,
                letterSpacing: .3,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
