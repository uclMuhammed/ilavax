enum NoteType {
  none('None'),
  note('Note'),
  list('List'),
  board('Board');

  final String value;
  const NoteType(this.value);

  static NoteType fromString(String value) {
    return NoteType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => throw Exception('Geçersiz not tipi: $value'),
    );
  }

  String toJson() => value;
}

extension NoteTypeX on NoteType {
  String get value => toString().split('.').last;
}
