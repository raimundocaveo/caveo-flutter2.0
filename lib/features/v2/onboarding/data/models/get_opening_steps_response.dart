class GetOpeningStepsResponse {
  final String step;
  final String currentQuestion;

  GetOpeningStepsResponse({
    required this.step,
    required this.currentQuestion,
  });

  factory GetOpeningStepsResponse.fromJson(Map<String, dynamic> json) {
    return GetOpeningStepsResponse(
      step: json['step'],
      currentQuestion: json['currentQuestion'],
    );
  }
}
