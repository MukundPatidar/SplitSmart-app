enum SplitType {
  EQUAL,
  EXACT,
  PERCENTAGE,
  SHARE;

  static SplitType fromString(String? value) {
    if (value == null) return SplitType.EQUAL;
    return SplitType.values.firstWhere(
      (e) => e.name.toUpperCase() == value.toUpperCase(),
      orElse: () => SplitType.EQUAL,
    );
  }

  String toJson() => name;
}
