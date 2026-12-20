class User {
  final int? id;
  final String name;
  final String mobileNo;
  final bool isRegistered;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const User({
    this.id,
    required this.name,
    required this.mobileNo,
    this.isRegistered = false,
    this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] != null ? (json['id'] as num).toInt() : null,
      name: json['name'] as String? ?? '',
      mobileNo: (json['mobileNo'] ?? json['mobile_no']) as String? ?? '',
      isRegistered:
          (json['isRegistered'] ?? json['is_registered']) as bool? ?? false,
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
      'name': name,
      'mobileNo': mobileNo,
      'isRegistered': isRegistered,
      if (createdAt != null) 'createdAt': createdAt!.toIso8601String(),
      if (updatedAt != null) 'updatedAt': updatedAt!.toIso8601String(),
    };
  }

  User copyWith({
    int? id,
    String? name,
    String? mobileNo,
    bool? isRegistered,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      mobileNo: mobileNo ?? this.mobileNo,
      isRegistered: isRegistered ?? this.isRegistered,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          mobileNo == other.mobileNo &&
          isRegistered == other.isRegistered &&
          createdAt == other.createdAt &&
          updatedAt == other.updatedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      mobileNo.hashCode ^
      isRegistered.hashCode ^
      createdAt.hashCode ^
      updatedAt.hashCode;

  @override
  String toString() {
    return 'User(id: $id, name: $name, mobileNo: $mobileNo, isRegistered: $isRegistered, createdAt: $createdAt, updatedAt: $updatedAt)';
  }
}
