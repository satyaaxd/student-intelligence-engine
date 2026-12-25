import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/ui/app_card.dart';
import '../../../../shared/widgets/ui/app_progress.dart';

class IntelligenceRow extends StatelessWidget {
  const IntelligenceRow({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        
        if (width >= 1100) {
          return const Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 3, child: _ProfileMatchCard()),
              SizedBox(width: AppSpacing.s16),
              Expanded(flex: 4, child: _TopOpportunitiesCard()),
              SizedBox(width: AppSpacing.s16),
              Expanded(flex: 3, child: _FocusAreasCard()),
            ],
          );
        } else if (width >= 800) {
          return Column(
            children: [
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _ProfileMatchCard()),
                  SizedBox(width: AppSpacing.s16),
                  Expanded(child: _FocusAreasCard()),
                ],
              ),
              const SizedBox(height: AppSpacing.s16),
              const _TopOpportunitiesCard(),
            ],
          );
        } else {
          return Column(
            children: const [
              _ProfileMatchCard(),
              SizedBox(height: AppSpacing.s16),
              _TopOpportunitiesCard(),
              SizedBox(height: AppSpacing.s16),
              _FocusAreasCard(),
            ],
          );
        }
      },
    );
  }
}

class _ProfileMatchCard extends StatelessWidget {
  const _ProfileMatchCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your Profile Match', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: AppSpacing.s24),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 130,
                  height: 130,
                  child: CustomPaint(
                    painter: _DonutPainter(
                      colors: [AppColors.success, AppColors.accent, AppColors.information, AppColors.primary],
                      values: [0.35, 0.25, 0.15, 0.12], // totals 87%
                      trackColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('87%', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                          Text('Match', style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.s20),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLegendItem(context, 'Skills Match', AppColors.success),
                      const SizedBox(height: AppSpacing.s8),
                      _buildLegendItem(context, 'Interest Match', AppColors.accent),
                      const SizedBox(height: AppSpacing.s8),
                      _buildLegendItem(context, 'Academic Match', AppColors.information),
                      const SizedBox(height: AppSpacing.s8),
                      _buildLegendItem(context, 'Goal Alignment', AppColors.primary),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.s24),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s16, vertical: AppSpacing.s12),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'You\'re well positioned for AI & Cybersecurity roles!',
                    style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                  ),
                ),
                Icon(Icons.arrow_forward, size: 16, color: AppColors.primary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLegendItem(BuildContext context, String label, Color color) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: AppSpacing.s8),
        Expanded(
          child: Text(
            label, 
            style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 11),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}

class _DonutPainter extends CustomPainter {
  final List<Color> colors;
  final List<double> values;
  final Color trackColor;
  
  _DonutPainter({required this.colors, required this.values, required this.trackColor});
  
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10.0
      ..strokeCap = StrokeCap.round;
      
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    
    // Draw track
    paint.color = trackColor;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint);
    
    // Draw segments
    double startAngle = -math.pi / 2;
    for (int i = 0; i < values.length; i++) {
      final sweepAngle = values[i] * 2 * math.pi;
      paint.color = colors[i];
      // small gap between segments
      canvas.drawArc(rect, startAngle, sweepAngle - 0.05, false, paint);
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class _TopOpportunitiesCard extends StatefulWidget {
  const _TopOpportunitiesCard();

  @override
  State<_TopOpportunitiesCard> createState() => _TopOpportunitiesCardState();
}

class _TopOpportunitiesCardState extends State<_TopOpportunitiesCard> {
  final Set<String> _bookmarkedIds = {};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    // Using requested specific mock data for display
    final items = [
      {'id': '1', 'title': 'AI Research Intern', 'org': 'Google', 'loc': 'Bengaluru, India', 'match': 94, 'color': AppColors.success},
      {'id': '2', 'title': 'Security Engineer Intern', 'org': 'Microsoft', 'loc': 'Remote', 'match': 88, 'color': AppColors.accent},
      {'id': '3', 'title': 'GenAI Hackathon 2026', 'org': 'Unstop', 'loc': 'Online', 'match': 82, 'color': AppColors.information},
    ];

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Top Opportunities for You', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              InkWell(
                onTap: () => context.go('/opportunities'),
                child: Text('View all →', style: theme.textTheme.bodySmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (context, index) => const Divider(height: AppSpacing.s24),
            itemBuilder: (context, index) {
              final opp = items[index];
              final id = opp['id'] as String;
              final isBookmarked = _bookmarkedIds.contains(id);
              final color = opp['color'] as Color;
                
                return InkWell(
                  onTap: () {},
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(Icons.business, color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
                      ),
                      const SizedBox(width: AppSpacing.s16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(opp['title'] as String, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                            const SizedBox(height: 2),
                            Text('${opp['org']} · ${opp['loc']}', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.6))),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.s12),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text('${opp['match']}% Match', style: theme.textTheme.labelSmall?.copyWith(color: color, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: AppSpacing.s8),
                      IconButton(
                        icon: Icon(
                          isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                          color: isBookmarked ? AppColors.primary : theme.colorScheme.onSurface.withValues(alpha: 0.4),
                        ),
                        onPressed: () {
                          setState(() {
                            if (isBookmarked) {
                              _bookmarkedIds.remove(id);
                            } else {
                              _bookmarkedIds.add(id);
                            }
                          });
                        },
                        iconSize: 22,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _FocusAreasCard extends StatelessWidget {
  const _FocusAreasCard();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    final items = [
      {'name': 'AI / ML', 'progress': 0.80, 'color': AppColors.primary},
      {'name': 'Cybersecurity', 'progress': 0.65, 'color': AppColors.accent},
      {'name': 'Research', 'progress': 0.55, 'color': AppColors.success},
      {'name': 'Product Development', 'progress': 0.40, 'color': AppColors.information},
    ];

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.s20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Your Focus Areas', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              InkWell(
                onTap: () {},
                child: Text('Edit →', style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurface.withValues(alpha: 0.5))),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.s24),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: AppSpacing.s20),
            itemBuilder: (context, index) {
              final area = items[index];
              final progress = area['progress'] as double;
              final color = area['color'] as Color;
                
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            area['name'] as String, 
                            style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        Text('${(progress * 100).toInt()}%', style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.s8),
                    AppLinearProgress(
                      progress: progress,
                      color: color,
                      height: 6,
                      backgroundColor: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
