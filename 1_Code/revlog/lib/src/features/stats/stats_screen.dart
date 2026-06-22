import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class StatsScreen extends StatefulWidget {
  const StatsScreen({super.key});

  @override
  State<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  int _period = 0; // 0=주간, 1=월간
  final repo = MockRepository.instance;

  @override
  Widget build(BuildContext context) {
    final stats = repo.getStats();
    final subjects = repo.subjects;

    return RevScaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(title: const Text('통계')),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildPeriodToggle(),
            const SizedBox(height: AppSpacing.lg),
            _buildSummaryCards(stats),
            const SizedBox(height: AppSpacing.xl),
            const SectionHeader(title: '공부 시간'),
            const SizedBox(height: AppSpacing.md),
            _buildBarChart(stats.weeklyData),
            const SizedBox(height: AppSpacing.xl),
            const SectionHeader(title: '과목별 분포'),
            const SizedBox(height: AppSpacing.md),
            _buildPieSection(subjects),
            const SizedBox(height: AppSpacing.xl),
            const SectionHeader(title: '집중도 추이'),
            const SizedBox(height: AppSpacing.md),
            _buildFocusChart(),
            const SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodToggle() {
    return RevSegmentedControl(
      labels: const ['주간', '월간'],
      selectedIndex: _period,
      onChanged: (i) => setState(() => _period = i),
    );
  }

  Widget _buildSummaryCards(StatsSummary stats) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            value: '${stats.weekMinutes ~/ 60}h ${stats.weekMinutes % 60}m',
            label: '이번 주 총 공부',
            icon: Icons.access_time_rounded,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _StatCard(
            value: '${(stats.focusRate * 100).round()}%',
            label: '평균 집중률',
            icon: Icons.center_focus_strong_rounded,
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: _StatCard(
            value: '${stats.streakDays}일',
            label: '연속 공부',
            icon: Icons.local_fire_department_rounded,
            color: AppColors.warning,
          ),
        ),
      ],
    );
  }

  Widget _buildBarChart(List<int> data) {
    const days = ['월', '화', '수', '목', '금', '토', '일'];
    final maxY = data.isEmpty ? 1.0 : (data.reduce((a, b) => a > b ? a : b) / 60).ceilToDouble();

    return RevCard(
      child: SizedBox(
        height: 180,
        child: BarChart(
          BarChartData(
            maxY: maxY + 1,
            barTouchData: BarTouchData(
              touchTooltipData: BarTouchTooltipData(
                getTooltipItem: (group, groupIdx, rod, rodIdx) {
                  final min = data[group.x];
                  return BarTooltipItem(
                    '${min ~/ 60}h ${min % 60}m',
                    const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                },
              ),
            ),
            titlesData: FlTitlesData(
              show: true,
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, _) => Text(
                    days[value.toInt()],
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 30,
                  getTitlesWidget: (value, _) => value % 1 == 0
                      ? Text(
                          '${value.toInt()}h',
                          style: const TextStyle(
                            fontSize: 10,
                            color: AppColors.muted,
                          ),
                        )
                      : const SizedBox.shrink(),
                ),
              ),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: FlGridData(
              show: true,
              drawHorizontalLine: true,
              horizontalInterval: 1,
              getDrawingHorizontalLine: (_) => const FlLine(
                color: AppColors.border,
                strokeWidth: 1,
              ),
              drawVerticalLine: false,
            ),
            borderData: FlBorderData(show: false),
            barGroups: data.asMap().entries.map((e) {
              final isToday = e.key == DateTime.now().weekday - 1;
              return BarChartGroupData(
                x: e.key,
                barRods: [
                  BarChartRodData(
                    toY: e.value / 60,
                    color: isToday ? AppColors.primary : AppColors.primarySoft,
                    width: 22,
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildPieSection(List<Subject> subjects) {
    final total = subjects.fold<int>(0, (sum, s) => sum + s.weekMinutes);

    return RevCard(
      child: Row(
        children: [
          SizedBox(
            width: 120,
            height: 120,
            child: PieChart(
              PieChartData(
                sectionsSpace: 2,
                centerSpaceRadius: 30,
                sections: subjects.map<PieChartSectionData>((s) {
                  return PieChartSectionData(
                    value: s.weekMinutes.toDouble(),
                    color: s.color,
                    radius: 28,
                    title: '',
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: subjects.map<Widget>((s) {
                final pct = total == 0 ? 0 : (s.weekMinutes / total * 100).round();
                return Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    children: [
                      Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: s.color,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          s.name,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      Text(
                        '$pct%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: s.color,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFocusChart() {
    final spots = [
      const FlSpot(0, 0.75),
      const FlSpot(1, 0.82),
      const FlSpot(2, 0.70),
      const FlSpot(3, 0.88),
      const FlSpot(4, 0.85),
      const FlSpot(5, 0.90),
      const FlSpot(6, 0.82),
    ];
    const days = ['월', '화', '수', '목', '금', '토', '일'];

    return RevCard(
      child: SizedBox(
        height: 140,
        child: LineChart(
          LineChartData(
            minY: 0.5,
            maxY: 1.0,
            lineTouchData: LineTouchData(
              touchTooltipData: LineTouchTooltipData(
                getTooltipItems: (spots) => spots.map((s) {
                  return LineTooltipItem(
                    '${(s.y * 100).round()}%',
                    const TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  );
                }).toList(),
              ),
            ),
            titlesData: FlTitlesData(
              bottomTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  getTitlesWidget: (value, _) => Text(
                    days[value.toInt()],
                    style: const TextStyle(fontSize: 11, color: AppColors.muted),
                  ),
                ),
              ),
              leftTitles: AxisTitles(
                sideTitles: SideTitles(
                  showTitles: true,
                  reservedSize: 36,
                  getTitlesWidget: (value, _) => Text(
                    '${(value * 100).round()}%',
                    style: const TextStyle(fontSize: 10, color: AppColors.muted),
                  ),
                  interval: 0.1,
                ),
              ),
              topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            ),
            gridData: FlGridData(
              drawHorizontalLine: true,
              horizontalInterval: 0.1,
              getDrawingHorizontalLine: (_) => const FlLine(
                color: AppColors.border,
                strokeWidth: 1,
              ),
              drawVerticalLine: false,
            ),
            borderData: FlBorderData(show: false),
            lineBarsData: [
              LineChartBarData(
                spots: spots,
                isCurved: true,
                color: AppColors.success,
                barWidth: 2.5,
                belowBarData: BarAreaData(
                  show: true,
                  color: AppColors.success.withValues(alpha: 0.1),
                ),
                dotData: FlDotData(
                  show: true,
                  getDotPainter: (spot, pct, barData, idx) => FlDotCirclePainter(
                    radius: 3,
                    color: AppColors.success,
                    strokeColor: Colors.white,
                    strokeWidth: 1.5,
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

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
    required this.color,
  });

  final String value;
  final String label;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: AppRadius.cardBR,
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.muted,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
