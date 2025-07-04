class SchedulePlaceOption {
  final String title;
  final String description;
  final bool isRecommended;

  SchedulePlaceOption({
    required this.title,
    required this.description,
    this.isRecommended = false,
  });
}
