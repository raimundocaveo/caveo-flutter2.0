import 'package:flutter/material.dart';

mixin FormProgressWizard {
  int _currentStep = 0;
  bool validResponse = true;

  int get currentStep {
    return _currentStep;
  }

  int get totalSteps {
    List pages = getFormWizardWidgets();
    return pages.length ?? 0;
  }

  bool get isFirstStep {
    return currentStep == 0;
  }

  bool get isFinalStep {
    return currentStep == (totalSteps - 1);
  }

  void _onPressBackButton(BuildContext context) {
    applyState(() {
      resetForm(context);
      _currentStep > 0 ? _currentStep-- : 0;
      initializeForm(context, index: currentStep);
    });
  }

  void _onPressNextButton(BuildContext context) {
    validateStep(index: currentStep);

    if (!isValidForm(index: currentStep) ||
        preventNextPage(
            index: currentStep, isFirst: isFinalStep, isFinal: isFinalStep)) {
      return;
    }

    if (isFinalStep) {
      onFormSubmit(context);
      return;
    }

    onStepSubmit(context, index: currentStep);

    applyState(() {
      _currentStep++;
      resetForm(context);
      initializeForm(context, index: currentStep);
    });
  }

  void validateStep({int index}) {}

  bool preventNextPage({int index, bool isFirst, bool isFinal}) {
    return false;
  }

  bool isValidForm({int index}) {
    return true;
  }

  List<Function(BuildContext context)> getFormWizardWidgets();
  void onFormSubmit(BuildContext context);
  void onStepSubmit(BuildContext context, {int index});
  void initializeForm(BuildContext context, {int index});
  void resetForm(BuildContext context);
  void applyState(Function callback);

  Widget buildFormWizardContainer(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: buildFormWizardBody(context),
    ));
  }

  Widget buildFormWizardBody(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: BackButton(
            color: Color.fromRGBO(36, 179, 107, 1),
            onPressed: () {
              isFirstStep ? Navigator.pop(context) : _onPressBackButton(context);
            },
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            children: <Widget>[
              _buildFormProgressBar(context, currentStep),
            ],
          ),
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16.0),
          child: _buildFormCurrentView(context, currentStep),
        ),
        _buildFormNextButton(context)
      ],
    );
  }

  Widget _buildFormProgressBar(BuildContext context, int step) {
    return Row(children: [
      Expanded(
          child: Container(
        child: Text(
          "Progresso",
          style: TextStyle(color: Colors.red),
        ),
      ))
    ]);
  }

  Widget _buildFormCurrentView(BuildContext context, int step) {
    List<Function(BuildContext)> widgets = getFormWizardWidgets();
    dynamic builder = widgets[step];
    return builder != null
        ? builder(context)
        : Center(
            child: Text("Empty"),
          );
  }

  Widget _buildFormNextButton(BuildContext context) {
    return Expanded(
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          child: ButtonTheme(
            minWidth: MediaQuery.of(context).size.width,
            height: 50,
            child: FlatButton(
              color: validResponse
                  ? Theme.of(context).primaryColor
                  : Theme.of(context).disabledColor,
              child: Text(
                'Continuar',
                style: TextStyle(
                    fontSize: 15,
                    color: validResponse ? Colors.white : Colors.black),
              ),
              onPressed: () => _onPressNextButton(context),
            ),
          ),
        ),
      ),
    );
  }
}
