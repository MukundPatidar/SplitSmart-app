import '../enums/payment_mode.dart';
import 'category.dart';
import 'user.dart';

class PersonalExpense {
  final int? id;
  final User user;
  final Category? category;
  final String title;
  final double amount;
  final PaymentMode? paymentMode;
  final DateTime expenseDate;
  final String? notes;
  final bool isDeleted;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const PersonalExpense({
    this.id,
    required this.user,
    this.category,
    required this.title,
    required this.amount,
    this.paymentMode,
    required this.expenseDate,
    this.notes,
    this.isDeleted = false,
    this.createdAt,
    this.updatedAt,
  });

  factory PersonalExpense.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    final categoryJson = json['category'];
    final rawExpenseDate = json['expenseDate'] ?? json['expense_date'];
    final parsedExpenseDate = rawExpenseDate != null
        ? DateTime.tryParse(rawExpenseDate.toString()) ?? DateTime.now()
        : DateTime.now();

    return PersonalExpense(
      id: json['id'] != null ? (json['id'] as num).toInt() : null,
      user: userJson is Map<String, dynamic>
          ? User.fromJson(userJson)
          : const User(name: '', mobileNo: ''),
      category: categoryJson is Map<String, dynamic>
          ? Category.fromJson(categoryJson)
          : null,
      title: json['title'] as String? ?? '',
      amount: json['amount'] != null ? (json['amount'] as num).toDouble() : 0.0,
      paymentMode: PaymentMode.fromString(
        (json['paymentMode'] ?? json['payment_mode']) as String?,
      ),
      expenseDate: parsedExpenseDate,
      notes: json['notes'] as String?,
      isDeleted: (json['isDeleted'] ?? json['is_deleted']) as bool? ?? false,
      createdAt: json['createdAt'] != null || json['created_at'] != null
          ? DateTime.tryParse(
              (json['createdAt'] ?? json['created_at']).toString(),
            )
          : null,
      updatedAt: json['updatedAt'] != null || json['updated_at'] != null
          ? DateTime.tryParse(
              (json['updatedAt'] ?? json['updated_at']).toString(),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'user': user.toJson(),
      if (category != null) 'category': category!.toJson(),
      'title': title,
      'amount': amount,
      if (paymentMode != null) 'paymentMode': paymentMode!.toJson(),
      'expenseDate':
          '${expenseDate.year.toString().padLeft(4, '0')}-${expenseDate.month.toString().padLeft(2, '0')}-${expenseDate.day.toString().padLeft(2, '0')}',
      if (notes != null) 'notes': notes,
      'isDeleted': isDeleted,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  PersonalExpense copyWith({
    int? id,
    User? user,
    Category? category,
    String? title,
    double? amount,
    PaymentMode? paymentMode,
    DateTime? expenseDate,
    String? notes,
    bool? isDeleted,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return PersonalExpense(
      id: id ?? this.id,
      user: user ?? this.user,
      category: category ?? this.category,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      paymentMode: paymentMode ?? this.paymentMode,
      expenseDate: expenseDate ?? this.expenseDate,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PersonalExpense &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          user == other.user &&
          category == other.category &&
          title == other.title &&
          amount == other.amount &&
          paymentMode == other.paymentMode &&
          expenseDate == other.expenseDate &&
          notes == other.notes &&
          isDeleted == other.isDeleted &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      user.hashCode ^
      category.hashCode ^
      title.hashCode ^
      amount.hashCode ^
      paymentMode.hashCode ^
      expenseDate.hashCode ^
      notes.hashCode ^
      isDeleted.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;

  @override
  String toString() {
    return 'PersonalExpense(id: $id, title: $title, amount: $amount, paymentMode: $paymentMode)';
  }
}
