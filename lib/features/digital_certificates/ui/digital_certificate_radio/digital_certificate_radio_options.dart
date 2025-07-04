class DigitalCertificateRadioOption {
  final String title;
  final String description;
  final bool isRecommended;

  DigitalCertificateRadioOption({
    required this.title,
    required this.description,
    this.isRecommended = false,
  });
}