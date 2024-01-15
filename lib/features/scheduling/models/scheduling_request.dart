class SchedulingRequest {
  final String? date;
  final String? period;
  final bool hasScheduling;

  SchedulingRequest({
    this.date,
    this.period,
    required this.hasScheduling,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'date': date,
      'period': period,
      'alreadyHaveCertificate': hasScheduling,
    };
  }

  factory SchedulingRequest.fromMap(Map<String, dynamic> map) {
    return SchedulingRequest(
      date: map['date'],
      period: map['period'],
      hasScheduling: map['alreadyHaveCertificate'],
    );
  }
}
