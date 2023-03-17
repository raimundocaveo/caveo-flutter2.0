import 'dart:convert';

import 'step_form.dart';

class OnboardingForm {
  String? currentQuestion;
  List<StepForm> form;

  OnboardingForm({
    this.currentQuestion,
    required this.form,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header': {'currentQuestion': currentQuestion},
      'form': form.map((value) => value.toMap()).toList(),
    };
  }

  factory OnboardingForm.fromMap(Map<String, dynamic> map) {
    return OnboardingForm(
      currentQuestion: map['header']['currentQuestion'],
      form: List<StepForm>.from(map['form'].map((value) => StepForm.fromMap(value))),
    );
  }

  String toJson() => json.encode(toMap());
}
