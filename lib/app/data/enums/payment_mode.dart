enum PaymentMode {
  CASH,
  UPI,
  CARD,
  NET_BANKING,
  OTHER;

  static PaymentMode? fromString(String? value) {
    if (value == null) return null;
    return PaymentMode.values.firstWhere(
      (e) => e.name.toUpperCase() == value.toUpperCase(),
      orElse: () => PaymentMode.OTHER,
    );
  }

  String toJson() => name;
}
