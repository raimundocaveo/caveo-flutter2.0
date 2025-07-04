class DigitalCertificateRadioOption {
  final int id;
  final String distance;
  final String address;
  final bool isRecommended;

  DigitalCertificateRadioOption({
    required this.id,
    required this.distance,
    required this.address,
    this.isRecommended = false,
  });
}