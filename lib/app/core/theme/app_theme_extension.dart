import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Colours Material doesn't provide, specific to a bill-splitting app.
///
/// Access with `context.semantic.positive` etc.
@immutable
class AppSemanticColors extends ThemeExtension<AppSemanticColors> {
  const AppSemanticColors({
    required this.positive,
    required this.onPositive,
    required this.positiveContainer,
    required this.negative,
    required this.onNegative,
    required this.negativeContainer,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.info,
    required this.onInfo,
    required this.infoContainer,
    required this.settled,
  });

  /// You are owed / success.
  final Color positive;
  final Color onPositive;
  final Color positiveContainer;

  /// You owe / failure.
  final Color negative;
  final Color onNegative;
  final Color negativeContainer;

  final Color warning;
  final Color onWarning;
  final Color warningContainer;

  final Color info;
  final Color onInfo;
  final Color infoContainer;

  /// Settled up / zero balance.
  final Color settled;

  /// Picks the right colour for a balance: >0 owed to you, <0 you owe.
  Color forBalance(num balance) =>
      balance > 0 ? positive : (balance < 0 ? negative : settled);

  static const light = AppSemanticColors(
    positive: AppColors.positive,
    onPositive: AppColors.white,
    positiveContainer: AppColors.positiveContainer,
    negative: AppColors.negative,
    onNegative: AppColors.white,
    negativeContainer: AppColors.negativeContainer,
    warning: AppColors.warning,
    onWarning: AppColors.white,
    warningContainer: AppColors.warningContainer,
    info: AppColors.info,
    onInfo: AppColors.white,
    infoContainer: AppColors.infoContainer,
    settled: AppColors.settled,
  );

  static const dark = AppSemanticColors(
    positive: AppColors.positiveDark,
    onPositive: AppColors.neutral950,
    positiveContainer: AppColors.positiveContainerDark,
    negative: AppColors.negativeDark,
    onNegative: AppColors.neutral950,
    negativeContainer: AppColors.negativeContainerDark,
    warning: AppColors.warningDark,
    onWarning: AppColors.neutral950,
    warningContainer: AppColors.warningContainerDark,
    info: AppColors.infoDark,
    onInfo: AppColors.neutral950,
    infoContainer: AppColors.infoContainerDark,
    settled: AppColors.settledDark,
  );

  @override
  AppSemanticColors copyWith({
    Color? positive,
    Color? onPositive,
    Color? positiveContainer,
    Color? negative,
    Color? onNegative,
    Color? negativeContainer,
    Color? warning,
    Color? onWarning,
    Color? warningContainer,
    Color? info,
    Color? onInfo,
    Color? infoContainer,
    Color? settled,
  }) {
    return AppSemanticColors(
      positive: positive ?? this.positive,
      onPositive: onPositive ?? this.onPositive,
      positiveContainer: positiveContainer ?? this.positiveContainer,
      negative: negative ?? this.negative,
      onNegative: onNegative ?? this.onNegative,
      negativeContainer: negativeContainer ?? this.negativeContainer,
      warning: warning ?? this.warning,
      onWarning: onWarning ?? this.onWarning,
      warningContainer: warningContainer ?? this.warningContainer,
      info: info ?? this.info,
      onInfo: onInfo ?? this.onInfo,
      infoContainer: infoContainer ?? this.infoContainer,
      settled: settled ?? this.settled,
    );
  }

  @override
  AppSemanticColors lerp(ThemeExtension<AppSemanticColors>? other, double t) {
    if (other is! AppSemanticColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppSemanticColors(
      positive: l(positive, other.positive),
      onPositive: l(onPositive, other.onPositive),
      positiveContainer: l(positiveContainer, other.positiveContainer),
      negative: l(negative, other.negative),
      onNegative: l(onNegative, other.onNegative),
      negativeContainer: l(negativeContainer, other.negativeContainer),
      warning: l(warning, other.warning),
      onWarning: l(onWarning, other.onWarning),
      warningContainer: l(warningContainer, other.warningContainer),
      info: l(info, other.info),
      onInfo: l(onInfo, other.onInfo),
      infoContainer: l(infoContainer, other.infoContainer),
      settled: l(settled, other.settled),
    );
  }
}
