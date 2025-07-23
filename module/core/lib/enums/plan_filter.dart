enum PlanFilter {
  all('default'),
  pinned('pinned'),
  trashed('trashed'),
  archived('archived');

  final String value;
  const PlanFilter(this.value);
}
