import 'package:material_ui/material_ui.dart';

enum AppCardVariant { standard, highlighted, compact }

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.variant = AppCardVariant.standard,
    this.padding,
    this.onTap,
  });

  final Widget child;
  final AppCardVariant variant;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final effectivePadding = padding ?? _defaultPadding;
    final backgroundColor = switch (variant) {
      AppCardVariant.standard => colorScheme.surface,
      AppCardVariant.highlighted => colorScheme.primaryContainer,
      AppCardVariant.compact => colorScheme.surfaceContainerLow,
    };
    final foregroundColor = switch (variant) {
      AppCardVariant.standard => colorScheme.onSurface,
      AppCardVariant.highlighted => colorScheme.onPrimaryContainer,
      AppCardVariant.compact => colorScheme.onSurface,
    };
    final borderColor = switch (variant) {
      AppCardVariant.standard => colorScheme.outlineVariant,
      AppCardVariant.highlighted => colorScheme.primary.withValues(alpha: 0.35),
      AppCardVariant.compact => colorScheme.outlineVariant,
    };

    final content = Container(
      padding: effectivePadding,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(_radius),
        border: Border.all(color: borderColor),
      ),
      child: DefaultTextStyle.merge(
        style: TextStyle(color: foregroundColor),
        child: IconTheme.merge(
          data: IconThemeData(color: foregroundColor),
          child: child,
        ),
      ),
    );

    if (onTap == null) {
      return content;
    }

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(_radius),
        child: content,
      ),
    );
  }

  EdgeInsetsGeometry get _defaultPadding => switch (variant) {
    AppCardVariant.standard => const EdgeInsets.all(20),
    AppCardVariant.highlighted => const EdgeInsets.all(24),
    AppCardVariant.compact => const EdgeInsets.all(14),
  };

  double get _radius => switch (variant) {
    AppCardVariant.standard => 16,
    AppCardVariant.highlighted => 20,
    AppCardVariant.compact => 14,
  };
}
