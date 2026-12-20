import '../enums/split_type.dart';
import 'category.dart';
import 'expense_split.dart';
import 'group.dart';
import 'user.dart';

class Expense {
  final int? id;
  final Group group;
  final User paidBy;
  final User createdBy;
  final Category? category;
  final String title;
  final double totalAmount;
  final SplitType splitType;
  final DateTime expenseDate;
  final String? notes;
  final bool isDeleted;
  final List<ExpenseSplit> splits;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Expense({
    this.id,
    required this.group,
    required this.paidBy,
    required this.createdBy,
    this.category,
    required this.title,
    required this.totalAmount,
    this.splitType = SplitType.EQUAL,
    required this.expenseDate,
    this.notes,
    this.isDeleted = false,
    this.splits = const [],
    this.createdAt,
    this.updatedAt,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    final groupJson = json['group'];
    final paidByJson = json['paidBy'] ?? json['paid_by'];
    final createdByJson = json['createdBy'] ?? json['created_by'];
    final categoryJson = json['category'];
    final splitsJson = json['splits'];

    final rawExpenseDate = json['expenseDate'] ?? json['expense_date'];
    final parsedExpenseDate = rawExpenseDate != null
        ? DateTime.tryParse(rawExpenseDate.toString()) ?? DateTime.now()
        : DateTime.now();

    return Expense(
      id: json['id'] != null ? (json['id'] as num).toInt() : null,
      group: groupJson is Map<String, dynamic>
          ? Group.fromJson(groupJson)
          : Group(
              createdBy: const User(name: '', mobileNo: ''),
            ),
      paidBy: paidByJson is Map<String, dynamic>
          ? User.fromJson(paidByJson)
          : const User(name: '', mobileNo: ''),
      createdBy: createdByJson is Map<String, dynamic>
          ? User.fromJson(createdByJson)
          : const User(name: '', mobileNo: ''),
      category: categoryJson is Map<String, dynamic>
          ? Category.fromJson(categoryJson)
          : null,
      title: json['title'] as String? ?? '',
      totalAmount: json['totalAmount'] != null || json['total_amount'] != null
          ? ((json['totalAmount'] ?? json['total_amount']) as num).toDouble()
          : 0.0,
      splitType: SplitType.fromString(
        (json['splitType'] ?? json['split_type']) as String?,
      ),
      expenseDate: parsedExpenseDate,
      notes: json['notes'] as String?,
      isDeleted: (json['isDeleted'] ?? json['is_deleted']) as bool? ?? false,
      splits: splitsJson is List
          ? splitsJson
                .whereType<Map<String, dynamic>>()
                .map((s) => ExpenseSplit.fromJson(s))
                .toList()
          : const [],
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
      'group': group.toJson(),
      'paidBy': paidBy.toJson(),
      'createdBy': createdBy.toJson(),
      if (category != null) 'category': category!.toJson(),
      'title': title,
      'totalAmount': totalAmount,
      'splitType': splitType.toJson(),
      'expenseDate':
          '${expenseDate.year.toString().padLeft(4, '0')}-${expenseDate.month.toString().padLeft(2, '0')}-${expenseDate.day.toString().padLeft(2, '0')}',
      if (notes != null) 'notes': notes,
      'isDeleted': isDeleted,
      'splits': splits.map((s) => s.toJson()).toList(),
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  Expense copyWith({
    int? id,
    Group? group,
    User? paidBy,
    User? createdBy,
    Category? category,
    String? title,
    double? totalAmount,
    SplitType? splitType,
    DateTime? expenseDate,
    String? notes,
    bool? isDeleted,
    List<ExpenseSplit>? splits,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Expense(
      id: id ?? this.id,
      group: group ?? this.group,
      paidBy: paidBy ?? this.paidBy,
      createdBy: createdBy ?? this.createdBy,
      category: category ?? this.category,
      title: title ?? this.title,
      totalAmount: totalAmount ?? this.totalAmount,
      splitType: splitType ?? this.splitType,
      expenseDate: expenseDate ?? this.expenseDate,
      notes: notes ?? this.notes,
      isDeleted: isDeleted ?? this.isDeleted,
      splits: splits ?? this.splits,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Expense &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          group == other.group &&
          paidBy == other.paidBy &&
          createdBy == other.createdBy &&
          category == other.category &&
          title == other.title &&
          totalAmount == other.totalAmount &&
          splitType == other.splitType &&
          expenseDate == other.expenseDate &&
          notes == other.notes &&
          isDeleted == other.isDeleted &&
          splits == other.splits &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      group.hashCode ^
      paidBy.hashCode ^
      createdBy.hashCode ^
      category.hashCode ^
      title.hashCode ^
      totalAmount.hashCode ^
      splitType.hashCode ^
      expenseDate.hashCode ^
      notes.hashCode ^
      isDeleted.hashCode ^
      splits.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;

  @override
  String toString() {
    return 'Expense(id: $id, title: $title, totalAmount: $totalAmount, splitType: $splitType)';
  }
}
