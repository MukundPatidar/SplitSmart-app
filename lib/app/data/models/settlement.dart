import '../enums/payment_mode.dart';
import 'group.dart';
import 'user.dart';

class Settlement {
  final int? id;
  final Group group;
  final User payer;
  final User receiver;
  final double amount;
  final PaymentMode? paymentMode;
  final String? note;
  final DateTime settledAt;
  final User createdBy;
  final bool isDeleted;
  final DateTime? createdAt;

  const Settlement({
    this.id,
    required this.group,
    required this.payer,
    required this.receiver,
    required this.amount,
    this.paymentMode,
    this.note,
    required this.settledAt,
    required this.createdBy,
    this.isDeleted = false,
    this.createdAt,
  });

  factory Settlement.fromJson(Map<String, dynamic> json) {
    final groupJson = json['group'];
    final payerJson = json['payer'];
    final receiverJson = json['receiver'];
    final createdByJson = json['createdBy'] ?? json['created_by'];

    final rawSettledAt = json['settledAt'] ?? json['settled_at'];
    final parsedSettledAt = rawSettledAt != null
        ? DateTime.tryParse(rawSettledAt.toString()) ?? DateTime.now()
        : DateTime.now();

    return Settlement(
      id: json['id'] != null ? (json['id'] as num).toInt() : null,
      group: groupJson is Map<String, dynamic>
          ? Group.fromJson(groupJson)
          : Group(
              createdBy: const User(name: '', mobileNo: ''),
            ),
      payer: payerJson is Map<String, dynamic>
          ? User.fromJson(payerJson)
          : const User(name: '', mobileNo: ''),
      receiver: receiverJson is Map<String, dynamic>
          ? User.fromJson(receiverJson)
          : const User(name: '', mobileNo: ''),
      amount: json['amount'] != null ? (json['amount'] as num).toDouble() : 0.0,
      paymentMode: PaymentMode.fromString(
        (json['paymentMode'] ?? json['payment_mode']) as String?,
      ),
      note: json['note'] as String?,
      settledAt: parsedSettledAt,
      createdBy: createdByJson is Map<String, dynamic>
          ? User.fromJson(createdByJson)
          : const User(name: '', mobileNo: ''),
      isDeleted: (json['isDeleted'] ?? json['is_deleted']) as bool? ?? false,
      createdAt: json['createdAt'] != null || json['created_at'] != null
          ? DateTime.tryParse(
              (json['createdAt'] ?? json['created_at']).toString(),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'group': group.toJson(),
      'payer': payer.toJson(),
      'receiver': receiver.toJson(),
      'amount': amount,
      if (paymentMode != null) 'paymentMode': paymentMode!.toJson(),
      if (note != null) 'note': note,
      'settledAt': settledAt.toIso8601String(),
      'createdBy': createdBy.toJson(),
      'isDeleted': isDeleted,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
    };
  }

  Settlement copyWith({
    int? id,
    Group? group,
    User? payer,
    User? receiver,
    double? amount,
    PaymentMode? paymentMode,
    String? note,
    DateTime? settledAt,
    User? createdBy,
    bool? isDeleted,
    DateTime? createdAt,
  }) {
    return Settlement(
      id: id ?? this.id,
      group: group ?? this.group,
      payer: payer ?? this.payer,
      receiver: receiver ?? this.receiver,
      amount: amount ?? this.amount,
      paymentMode: paymentMode ?? this.paymentMode,
      note: note ?? this.note,
      settledAt: settledAt ?? this.settledAt,
      createdBy: createdBy ?? this.createdBy,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Settlement &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          group == other.group &&
          payer == other.payer &&
          receiver == other.receiver &&
          amount == other.amount &&
          paymentMode == other.paymentMode &&
          note == other.note &&
          settledAt == other.settledAt &&
          createdBy == other.createdBy &&
          isDeleted == other.isDeleted &&
          createdAt == other.createdAt;

  @override
  int get hashCode =>
      id.hashCode ^
      group.hashCode ^
      payer.hashCode ^
      receiver.hashCode ^
      amount.hashCode ^
      paymentMode.hashCode ^
      note.hashCode ^
      settledAt.hashCode ^
      createdBy.hashCode ^
      isDeleted.hashCode ^
      createdAt.hashCode;

  @override
  String toString() {
    return 'Settlement(id: $id, amount: $amount, paymentMode: $paymentMode, settledAt: $settledAt)';
  }
}
