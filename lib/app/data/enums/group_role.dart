enum GroupRole {
  ADMIN,
  MEMBER;

  static GroupRole fromString(String? value) {
    if (value == null) return GroupRole.MEMBER;
    return GroupRole.values.firstWhere(
      (e) => e.name.toUpperCase() == value.toUpperCase(),
      orElse: () => GroupRole.MEMBER,
    );
  }

  String toJson() => name;
}
