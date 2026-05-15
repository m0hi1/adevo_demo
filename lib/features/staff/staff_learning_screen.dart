import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:get/get.dart';

import '../../app/app_state.dart';
import '../../core/demo_data.dart';
import '../../core/models.dart';
import '../../core/theme.dart';
import '../../features/dish_detail/dish_detail_sheet.dart';
import '../../shared/widgets.dart';

class StaffLearningScreen extends StatelessWidget {
  const StaffLearningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    return Obx(() {
      final dish = demoDishes[state.staffDish.value];
      final hindi = state.hindi.value;
      return DemoShell(
        drawer: DemoDrawer(
          onHome: () => Navigator.of(
            context,
            rootNavigator: true,
          ).popUntil((route) => route.isFirst),
          onManager: () => Navigator.of(
            context,
            rootNavigator: true,
          ).popUntil((route) => route.isFirst),
          onStaff: () => state.nextStaffDish(),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Builder(
                    builder: (context) => IconButton(
                      onPressed: () => Scaffold.of(context).openDrawer(),
                      icon: const Icon(Icons.menu_rounded),
                    ),
                  ),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SectionLabel('03 · Staff learning'),
                        Text(
                          'Swipe, listen, quiz, earn XP.',
                          style: TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: hindi,
                    onChanged: state.setLanguage,
                    activeThumbColor: AppColors.accent,
                  ),
                  Text(
                    hindi ? 'हिन्दी' : 'EN',
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: _PhoneLesson(dish: dish, hindi: hindi),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: _Badge(
                      label: 'Streak',
                      value: '${state.streak.value} days',
                      icon: Icons.local_fire_department_rounded,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _Badge(
                      label: 'XP',
                      value: '${state.xp.value}',
                      icon: Icons.bolt_rounded,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: _Badge(
                      label: 'Badge',
                      value: 'Allergen Pro',
                      icon: Icons.workspace_premium_rounded,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}

class _PhoneLesson extends StatefulWidget {
  const _PhoneLesson({required this.dish, required this.hindi});
  final Dish dish;
  final bool hindi;

  @override
  State<_PhoneLesson> createState() => _PhoneLessonState();
}

class _PhoneLessonState extends State<_PhoneLesson> {
  final FlutterTts _tts = FlutterTts();
  double _dragDx = 0;
  double _dragDy = 0;

  @override
  void initState() {
    super.initState();
    _configureTts();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  Future<void> _playPronunciation() async {
    final pronunciation = widget.dish.pronunciation.trim().isNotEmpty
        ? widget.dish.pronunciation.trim()
        : widget.dish.name.trim();

    try {
      await _tts.stop();
      await _tts.setLanguage('en-US');
      await _tts.setSpeechRate(.34);
      await _tts.setPitch(1);
      await _tts.speak(pronunciation);
      Get.snackbar(
        'Playing pronunciation',
        pronunciation,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(milliseconds: 1100),
      );
    } catch (error) {
      final fallback = widget.hindi ? widget.dish.hindi : widget.dish.name;
      Get.snackbar(
        'Speaker unavailable',
        'Pronunciation: $pronunciation\nFallback: $fallback',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> _configureTts() async {
    await _tts.awaitSpeakCompletion(false);
    await _tts.setSpeechRate(.38);
    await _tts.setPitch(1);
    await _tts.setVolume(1);
  }

  @override
  Widget build(BuildContext context) {
    final state = Get.find<DemoState>();
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragUpdate: (details) => _dragDx += details.delta.dx,
      onVerticalDragUpdate: (details) => _dragDy += details.delta.dy,
      onHorizontalDragEnd: (_) {
        if (_dragDx.abs() > 36) {
          _dragDx < 0 ? state.nextStaffDish() : state.previousStaffDish();
        }
        _dragDx = 0;
      },
      onVerticalDragEnd: (_) {
        if (_dragDy.abs() > 36) {
          _dragDy < 0 ? state.nextStaffDish() : state.previousStaffDish();
        }
        _dragDy = 0;
      },
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 260),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        child: Container(
          key: ValueKey('${widget.dish.id}-${widget.hindi}'),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.black, Color(0xFF2A211A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(46),
            border: Border.all(color: Colors.black, width: 9),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .45),
                blurRadius: 46,
                offset: const Offset(0, 22),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: Column(
              children: [
                Container(
                  color: AppColors.ink,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Module 04 · ${widget.dish.category}',
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              widget.dish.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Pill('12 day streak', color: AppColors.accent),
                    ],
                  ),
                ),
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Positioned.fill(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () =>
                              DishDetailSheet.open(
                                context,
                                widget.dish,
                                mode: DishDetailMode.staff,
                              ),
                          child: Image.asset(
                            widget.dish.image,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: .04),
                                Colors.black.withValues(alpha: .10),
                                Colors.black.withValues(alpha: .88),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 14,
                        top: 14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: .50),
                            borderRadius: BorderRadius.circular(999),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: .12),
                            ),
                          ),
                          child: Text(
                            '${state.staffDish.value + 1}/${demoDishes.length}  ·  ${widget.dish.category}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: 16,
                        right: 16,
                        bottom: 16,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.hindi ? 'उच्चारण' : 'Pronunciation',
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.hindi
                                  ? widget.dish.hindi
                                  : widget.dish.pronunciation,
                              style: const TextStyle(
                                fontSize: 31,
                                height: .92,
                                fontWeight: FontWeight.w900,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              widget.hindi
                                  ? widget.dish.hindiExplain
                                  : widget.dish.guestExplain,
                              style: const TextStyle(
                                color: Colors.white,
                                height: 1.35,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: [
                                for (final a in widget.dish.allergens)
                                  Pill(a, color: AppColors.danger),
                                if (widget.dish.vegetarian)
                                  const Pill('Veg', color: AppColors.success),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: 18,
                        right: 18,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _GlassIconButton(
                              icon: Icons.info_outline_rounded,
                              onTap: () =>
                                  DishDetailSheet.open(
                                context,
                                widget.dish,
                                mode: DishDetailMode.staff,
                              ),
                            ),
                            const SizedBox(width: 8),
                            FloatingActionButton.small(
                              heroTag: 'sound-${widget.dish.id}',
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.black,
                              onPressed: _playPronunciation,
                              child: const Icon(Icons.volume_up_rounded),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  color: AppColors.ink,
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.line),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Guest asks:',
                              style: TextStyle(
                                color: AppColors.muted,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              '"Is ${widget.dish.name.split(' ').first} gluten-free?"',
                              style: const TextStyle(
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: FilledButton(
                                    onPressed: state.reward,
                                    style: FilledButton.styleFrom(
                                      backgroundColor: AppColors.success,
                                      foregroundColor: Colors.black,
                                    ),
                                    child: const Text('No, contains gluten'),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: state.reward,
                                    child: const Text('+45 XP'),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: state.previousStaffDish,
                              icon: const Icon(Icons.arrow_back_rounded),
                              label: const Text('Prev'),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: FilledButton.icon(
                              onPressed: state.nextStaffDish,
                              icon: const Icon(Icons.swipe_up_rounded),
                              label: const Text('Next'),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      _WhatsAppPreview(dishName: widget.dish.name),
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

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(99),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: .5),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withValues(alpha: .18)),
          ),
          child: Icon(icon, size: 18, color: Colors.white),
        ),
      ),
    );
  }
}

class _WhatsAppPreview extends StatelessWidget {
  const _WhatsAppPreview({required this.dishName});
  final String dishName;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.success.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.success.withValues(alpha: .35)),
      ),
      child: Row(
        children: [
          const Icon(Icons.chat_rounded, color: AppColors.success, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'WhatsApp: Today\'s lesson shared · $dishName',
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: () => Get.snackbar(
              'WhatsApp mock',
              'Lesson shared animation complete',
              snackPosition: SnackPosition.BOTTOM,
            ),
            icon: const Icon(Icons.send_rounded, size: 18),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.label, required this.value, required this.icon});
  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Icon(icon, color: AppColors.accent, size: 20),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w900),
          ),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
