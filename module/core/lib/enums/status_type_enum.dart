enum StatusType {
  owner('owner'),
  onlyWriter('writer'),
  onlyReader('reader');

  final String value;
  const StatusType(this.value);

  static StatusType fromString(String value) {
    return StatusType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => throw Exception('Geçersiz not tipi: $value'),
    );
  }

  String toJson() => value;
}

extension StatusTypeX on StatusType {
  String get value => toString().split('.').last;
}
