import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class RevScaffold extends StatelessWidget {
  const RevScaffold({
    super.key,
    required this.child,
    this.backgroundColor = AppColors.surface,
    this.appBar,
    this.bottomNavigationBar,
    this.safeArea = false,
  });

  final Widget child;
  final Color backgroundColor;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;
  final bool safeArea;

  @override
  Widget build(BuildContext context) {
    final body = safeArea ? SafeArea(child: child) : child;
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: appBar,
      bottomNavigationBar: bottomNavigationBar,
      body: body,
    );
  }
}

class RevCard extends StatelessWidget {
  const RevCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
    this.color,
    this.borderColor,
    this.onTap,
    this.borderRadius,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final Color? borderColor;
  final VoidCallback? onTap;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? AppRadius.cardBR;
    final content = Container(
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).colorScheme.surface,
        borderRadius: br,
        border: Border.all(color: borderColor ?? Theme.of(context).colorScheme.outline),
      ),
      padding: padding,
      child: child,
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      borderRadius: br,
      child: InkWell(onTap: onTap, borderRadius: br, child: content),
    );
  }
}

class RevHeroCard extends StatelessWidget {
  const RevHeroCard({
    super.key,
    required this.child,
    this.gradient,
    this.color = AppColors.darkHero,
    this.onTap,
    this.padding = const EdgeInsets.all(AppSpacing.xl),
    this.borderRadius,
  });

  final Widget child;
  final Gradient? gradient;
  final Color color;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? AppRadius.heroBR;
    final content = Container(
      decoration: BoxDecoration(
        color: gradient == null ? color : null,
        borderRadius: br,
        gradient: gradient,
      ),
      padding: padding,
      child: child,
    );

    if (onTap == null) return content;
    return Material(
      color: Colors.transparent,
      borderRadius: br,
      child: InkWell(onTap: onTap, borderRadius: br, child: content),
    );
  }
}

class RevChip extends StatelessWidget {
  const RevChip({
    super.key,
    required this.label,
    this.color = AppColors.primary,
    this.textColor = AppColors.white,
    this.icon,
    this.onTap,
    this.small = false,
    this.borderColor,
  });

  final String label;
  final Color color;
  final Color textColor;
  final IconData? icon;
  final VoidCallback? onTap;
  final bool small;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: small ? AppSpacing.sm : AppSpacing.md,
          vertical: small ? 3 : AppSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: color,
          borderRadius: AppRadius.chipBR,
          border: borderColor == null ? null : Border.all(color: borderColor!),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: small ? 10 : 12, color: textColor),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: small ? 10 : 12,
                fontWeight: FontWeight.w800,
                color: textColor,
                height: 1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RevOutlineChip extends StatelessWidget {
  const RevOutlineChip({
    super.key,
    required this.label,
    this.color = AppColors.primary,
    this.selected = false,
    this.onTap,
    this.icon,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? color : AppColors.white,
          borderRadius: AppRadius.chipBR,
          border: Border.all(color: selected ? color : AppColors.border, width: 1.5),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 14, color: selected ? AppColors.white : color),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: selected ? AppColors.white : AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RevSegmentedControl extends StatelessWidget {
  const RevSegmentedControl({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.dark = false,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: dark ? AppColors.darkCard : AppColors.white,
        borderRadius: AppRadius.chipBR,
        border: Border.all(color: dark ? AppColors.darkBorder : AppColors.border),
      ),
      child: Row(
        children: List.generate(labels.length, (i) {
          final selected = selectedIndex == i;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : Colors.transparent,
                  borderRadius: AppRadius.chipBR,
                ),
                child: Text(
                  labels[i],
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: selected
                        ? AppColors.white
                        : dark
                            ? AppColors.darkMuted
                            : AppColors.muted,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class MetricPill extends StatelessWidget {
  const MetricPill({
    super.key,
    required this.value,
    required this.label,
    this.color = AppColors.primary,
    this.valueColor,
    this.onTap,
  });

  final String value;
  final String label;
  final Color color;
  final Color? valueColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: AppRadius.cardBR),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              value,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: valueColor ?? color, height: 1.1),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class RevProgressBar extends StatelessWidget {
  const RevProgressBar({
    super.key,
    required this.value,
    this.color = AppColors.primary,
    this.backgroundColor,
    this.height = 6,
    this.borderRadius = AppRadius.chip,
  });

  final double value;
  final Color color;
  final Color? backgroundColor;
  final double height;
  final Radius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.all(borderRadius),
      child: SizedBox(
        height: height,
        child: Stack(
          children: [
            Container(color: backgroundColor ?? color.withValues(alpha: 0.12)),
            FractionallySizedBox(widthFactor: value.clamp(0.0, 1.0).toDouble(), child: Container(color: color)),
          ],
        ),
      ),
    );
  }
}

class LiveDot extends StatefulWidget {
  const LiveDot({super.key, this.color = AppColors.success, this.size = 8});
  final Color color;
  final double size;

  @override
  State<LiveDot> createState() => _LiveDotState();
}

class _LiveDotState extends State<LiveDot> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.35, end: 1).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (ctx, child) => Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(color: widget.color.withValues(alpha: _anim.value), shape: BoxShape.circle),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.actionLabel = '더보기',
    this.onAction,
    this.subtitle,
  });

  final String title;
  final Widget? action;
  final String actionLabel;
  final VoidCallback? onAction;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.ink)),
              if (subtitle != null) ...[
                const SizedBox(height: 2),
                Text(subtitle!, style: const TextStyle(fontSize: 11, color: AppColors.subtle)),
              ],
            ],
          ),
        ),
        if (action != null)
          action!
        else if (onAction != null)
          GestureDetector(
            onTap: onAction,
            child: Text(actionLabel, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.primary)),
          ),
      ],
    );
  }
}

class RevEmptyState extends StatelessWidget {
  const RevEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.action,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppColors.border)),
              child: Icon(icon, size: 32, color: AppColors.muted),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(title, style: Theme.of(context).textTheme.titleSmall?.copyWith(color: AppColors.ink), textAlign: TextAlign.center),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(subtitle!, style: const TextStyle(fontSize: 13, color: AppColors.muted), textAlign: TextAlign.center),
            ],
            if (action != null) ...[
              const SizedBox(height: AppSpacing.lg),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

class RevAvatar extends StatelessWidget {
  const RevAvatar({
    super.key,
    required this.name,
    this.size = 40,
    this.color = AppColors.primary,
    this.isLive = false,
  });

  final String name;
  final double size;
  final Color color;
  final bool isLive;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle),
          child: Center(
            child: Text(
              name.isNotEmpty ? name[0] : '?',
              style: TextStyle(fontSize: size * 0.38, fontWeight: FontWeight.w800, color: color),
            ),
          ),
        ),
        if (isLive)
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: size * 0.3,
              height: size * 0.3,
              decoration: BoxDecoration(color: AppColors.success, shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)),
            ),
          ),
      ],
    );
  }
}

class RevDivider extends StatelessWidget {
  const RevDivider({super.key, this.indent = 0});
  final double indent;

  @override
  Widget build(BuildContext context) {
    return Divider(height: 1, thickness: 1, indent: indent, color: AppColors.border);
  }
}

class RevKeyValueRow extends StatelessWidget {
  const RevKeyValueRow({
    super.key,
    required this.label,
    required this.value,
    this.color = AppColors.ink,
  });

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: const TextStyle(fontSize: 12, color: AppColors.muted, fontWeight: FontWeight.w600))),
        Text(value, style: TextStyle(fontSize: 13, color: color, fontWeight: FontWeight.w900)),
      ],
    );
  }
}

class RevBottomCta extends StatelessWidget {
  const RevBottomCta({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.dark = false,
  });

  final String label;
  final VoidCallback onPressed;
  final IconData? icon;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, AppSpacing.lg),
        decoration: BoxDecoration(
          color: dark ? AppColors.darkBg : AppColors.white,
          border: Border(top: BorderSide(color: dark ? AppColors.darkBorder : AppColors.border)),
        ),
        child: ElevatedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon ?? Icons.play_arrow_rounded),
          label: Text(label),
        ),
      ),
    );
  }
}

class RevLoading extends StatelessWidget {
  const RevLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary), strokeWidth: 2),
    );
  }
}