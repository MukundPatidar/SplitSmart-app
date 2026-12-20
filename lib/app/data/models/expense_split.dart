import 'user.dart';

class ExpenseSplit {
  final int? id;
  final User user;
  final double owedAmount;
  final double? sharePercentage;

  const ExpenseSplit({
    this.id,
    required this.user,
    required this.owedAmount,
    this.sharePercentage,
  });

  factory ExpenseSplit.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    return ExpenseSplit(
      id: json['id'] != null ? (json['id'] as num).toInt() : null,
      user: userJson is Map<String, dynamic>
          ? User.fromJson(userJson)
          : const User(name: '', mobileNo: ''),
      owedAmount: json['owedAmount'] != null || json['owed_amount'] != null
          ? ((json['owedAmount'] ?? json['owed_amount']) as num).toDouble()
          : 0.0,
      sharePercentage:
          json['sharePercentage'] != null || json['share_percentage'] != null
          ? ((json['sharePercentage'] ?? json['share_percentage']) as num)
                .toDouble()
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'user': user.toJson(),
      'owedAmount': owedAmount,
      if (sharePercentage != null) 'sharePercentage': sharePercentage,
    };
  }

  ExpenseSplit copyWith({
    int? id,
    User? user,
    double? owedAmount,
    double? sharePercentage,
  }) {
    return ExpenseSplit(
      id: id ?? this.id,
      user: user ?? this.user,
      owedAmount: owedAmount ?? this.owedAmount,
      sharePercentage: sharePercentage ?? this.sharePercentage,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExpenseSplit &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          user == other.user &&
          owedAmount == other.owedAmount &&
          sharePercentage == other.sharePercentage;

  @override
  int get hashCode =>
      id.hashCode ^
      user.hashCode ^
      owedAmount.hashCode ^
      sharePercentage.hashCode;

  @override
  String toString() {
    return 'ExpenseSplit(id: $id, user: ${user.name}, owedAmount: $owedAmount, sharePercentage: $sharePercentage)';
  }
}
