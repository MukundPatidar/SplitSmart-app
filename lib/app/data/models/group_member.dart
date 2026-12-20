import '../enums/group_role.dart';
import 'group.dart';
import 'user.dart';

class GroupMember {
  final int? id;
  final Group group;
  final User user;
  final GroupRole role;
  final User? addedBy;
  final bool isActive;
  final DateTime? joinedAt;

  const GroupMember({
    this.id,
    required this.group,
    required this.user,
    this.role = GroupRole.MEMBER,
    this.addedBy,
    this.isActive = true,
    this.joinedAt,
  });

  factory GroupMember.fromJson(Map<String, dynamic> json) {
    final groupJson = json['group'];
    final userJson = json['user'];
    final addedByJson = json['addedBy'] ?? json['added_by'];

    return GroupMember(
      id: json['id'] != null ? (json['id'] as num).toInt() : null,
      group: groupJson is Map<String, dynamic>
          ? Group.fromJson(groupJson)
          : Group(
              createdBy: const User(name: '', mobileNo: ''),
            ),
      user: userJson is Map<String, dynamic>
          ? User.fromJson(userJson)
          : const User(name: '', mobileNo: ''),
      role: GroupRole.fromString(json['role'] as String?),
      addedBy: addedByJson is Map<String, dynamic>
          ? User.fromJson(addedByJson)
          : null,
      isActive: (json['isActive'] ?? json['is_active']) as bool? ?? true,
      joinedAt: json['joinedAt'] != null || json['joined_at'] != null
          ? DateTime.tryParse(
              (json['joinedAt'] ?? json['joined_at']).toString(),
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'group': group.toJson(),
      'user': user.toJson(),
      'role': role.toJson(),
      if (addedBy != null) 'addedBy': addedBy!.toJson(),
      'isActive': isActive,
      if (joinedAt != null) 'joinedAt': joinedAt!.toIso8601String(),
    };
  }

  GroupMember copyWith({
    int? id,
    Group? group,
    User? user,
    GroupRole? role,
    User? addedBy,
    bool? isActive,
    DateTime? joinedAt,
  }) {
    return GroupMember(
      id: id ?? this.id,
      group: group ?? this.group,
      user: user ?? this.user,
      role: role ?? this.role,
      addedBy: addedBy ?? this.addedBy,
      isActive: isActive ?? this.isActive,
      joinedAt: joinedAt ?? this.joinedAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GroupMember &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          group == other.group &&
          user == other.user &&
          role == other.role &&
          addedBy == other.addedBy &&
          isActive == other.isActive &&
          joinedAt == other.joinedAt;

  @override
  int get hashCode =>
      id.hashCode ^
      group.hashCode ^
      user.hashCode ^
      role.hashCode ^
      addedBy.hashCode ^
      isActive.hashCode ^
      joinedAt.hashCode;

  @override
  String toString() {
    return 'GroupMember(id: $id, role: $role, isActive: $isActive)';
  }
}
