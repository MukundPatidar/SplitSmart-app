import 'user.dart';

class Group {
  final int? id;
  final String? name;
  final String? description;
  final User createdBy;
  final bool isArchived;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const Group({
    this.id,
    this.name,
    this.description,
    required this.createdBy,
    this.isArchived = false,
    this.createdAt,
    this.updatedAt,
  });

  factory Group.fromJson(Map<String, dynamic> json) {
    final createdByJson = json['createdBy'] ?? json['created_by'];
    return Group(
      id: json['id'] != null ? (json['id'] as num).toInt() : null,
      name: json['name'] as String?,
      description: json['description'] as String?,
      createdBy: createdByJson is Map<String, dynamic>
          ? User.fromJson(createdByJson)
          : const User(name: '', mobileNo: ''),
      isArchived: (json['isArchived'] ?? json['is_archived']) as bool? ?? false,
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
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      'createdBy': createdBy.toJson(),
      'isArchived': isArchived,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  Group copyWith({
    int? id,
    String? name,
    String? description,
    User? createdBy,
    bool? isArchived,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Group(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      createdBy: createdBy ?? this.createdBy,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Group &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          description == other.description &&
          createdBy == other.createdBy &&
          isArchived == other.isArchived &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      description.hashCode ^
      createdBy.hashCode ^
      isArchived.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;

  @override
  String toString() {
    return 'Group(id: $id, name: $name, isArchived: $isArchived)';
  }
}
