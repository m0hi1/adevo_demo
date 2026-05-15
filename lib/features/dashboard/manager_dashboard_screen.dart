import 'package:flutter/material.dart';

import '../../core/demo_data.dart';
import '../../core/theme.dart';
import '../../shared/widgets.dart';

class ManagerDashboardScreen extends StatelessWidget {
  const ManagerDashboardScreen({super.key, this.embed = false});
  final bool embed;

  @override
  Widget build(BuildContext context) {
    final content = ListView(
      children: [
        const SectionLabel('05 · Manager analytics'),
        const SizedBox(height: 10),
        Text(
          'Outlet readiness before service starts.',
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontSize: 30),
        ),
        const SizedBox(height: 18),
        GridView.count(
          crossAxisCount: MediaQuery.sizeOf(context).width < 720 ? 2 : 4,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.15,
          children: const [
            _Kpi(label: 'Total trained', value: '142', sub: 'staff this week'),
            _Kpi(label: 'Avg quiz', value: '9.2', sub: 'out of 10'),
            _Kpi(
              label: 'Readiness',
              value: '91%',
              sub: 'all outlets',
              accent: true,
            ),
            _Kpi(label: 'WhatsApp', value: '48', sub: 'modules pushed'),
          ],
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Outlet performance',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              ),
              const SizedBox(height: 16),
              for (final outlet in outlets)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: LinearMetric(
                    label: '${outlet.name}  ${outlet.delta}',
                    value: outlet.ready,
                    color: outlet.ready >= 90
                        ? AppColors.success
                        : outlet.ready >= 75
                        ? AppColors.warning
                        : AppColors.danger,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Critical insight',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: const Icon(
                      Icons.priority_high_rounded,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Text(
                'Staff confidence on Japanese fusion at Mumbai BKC is 42%, below weekend threshold. Push a 9-minute Sushi crash course.',
                style: TextStyle(color: AppColors.muted, height: 1.45),
              ),
              const SizedBox(height: 14),
              AccentButton(
                label: 'Push Sushi crash course',
                icon: Icons.send_rounded,
                onPressed: () {},
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Weak dishes',
                style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
              ),
              const SizedBox(height: 12),
              for (final row in const [
                ('Aburi Salmon Roll', '42%', AppColors.danger),
                ('Wild Mushroom Risotto', '56%', AppColors.warning),
                ('Wagyu Tataki', '61%', AppColors.warning),
                ('Saffron Arancini', '68%', AppColors.warning),
              ])
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          row.$1,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      Text(
                        row.$2,
                        style: TextStyle(
                          color: row.$3,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      TextButton(onPressed: () {}, child: const Text('Push')),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );

    if (embed) return content;
    return DemoShell(
      child: Padding(padding: const EdgeInsets.all(16), child: content),
    );
  }
}

class _Kpi extends StatelessWidget {
  const _Kpi({
    required this.label,
    required this.value,
    required this.sub,
    this.accent = false,
  });
  final String label;
  final String value;
  final String sub;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: AppColors.muted,
              fontSize: 10,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 28,
              color: accent ? AppColors.accent : AppColors.text,
            ),
          ),
          Text(
            sub,
            style: const TextStyle(color: AppColors.muted, fontSize: 11),
          ),
        ],
      ),
    );
  }
}
