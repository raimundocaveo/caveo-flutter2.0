import 'dart:convert';

import 'form_header.dart';
import 'step_form.dart';

class OnboardingForm {
  FormHeader formHeader;
  List<StepForm> form;

  OnboardingForm({
    required this.formHeader,
    required this.form,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'header': formHeader.toMap(),
      'form': form.map((value) => value.toMap()).toList(),
    };
  }

  factory OnboardingForm.fromMap(Map<String, dynamic> map) {
    return OnboardingForm(
      formHeader: FormHeader.fromMap(map['header']),
      form: List<StepForm>.from(map['form'].map((value) => StepForm.fromMap(value))),
    );
  }

  String toJson() => json.encode(toMap());
}
