import 'package:caveo/shared/components/gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

mixin FormProgressWizard {
  int _currentStep = 0;
  bool validResponse = false;
  bool formProgress = false;
  bool loading = false;
  Color textBarColor = Color(0xFF676C76);
  final _formKey = GlobalKey<FormState>();

  int get currentStep {
    return _currentStep;
  }

  int get totalSteps {
    List pages = getFormWizardWidgets();
    return pages.length ?? 0;
  }

  double get progress {
    return (currentStep + 1) / (totalSteps ?? 1);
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
      // ignore: unnecessary_statements
      _currentStep > 0 ? _currentStep-- : 0;
      initializeForm(context, index: currentStep);
    });
  }

  void _onPressNextButton(BuildContext context) async {
    loading = true;
    _formKey.currentState.validate();
    _formKey.currentState.save();

    validateStep(index: currentStep);

    final result = await isValidForm(index: currentStep);
    if (!result ||
        preventNextPage(
            index: currentStep, isFirst: isFinalStep, isFinal: isFinalStep)) {
      applyState(() {
        loading = false;
      });
      return;
    }

    if (isFinalStep) {
      onFormSubmit(context);
      applyState(() {
        loading = false;
      });
      return;
    }

    onStepSubmit(context, index: currentStep);

    applyState(() {
      _currentStep++;
      resetForm(context);
      initializeForm(context, index: currentStep);
      loading = false;
    });
  }

  void validateStep({int index}) {}

  bool preventNextPage({int index, bool isFirst, bool isFinal}) {
    return false;
  }

  Future<bool> isValidForm({int index}) async {
    return validResponse;
  }

  List<Function(BuildContext context)> getFormWizardWidgets();
  void onFormSubmit(BuildContext context);
  void onStepSubmit(BuildContext context, {int index});
  void initializeForm(BuildContext context, {int index});
  void resetForm(BuildContext context);
  void applyState(Function callback);
  String getFormTitle();

  Widget buildFormWizardContainer(BuildContext context) {
    return SafeArea(
        child: Scaffold(
      body: Form(
        key: _formKey,
        child: buildFormWizardBody(context),
      ),
    ));
  }

  Widget _buildFormTitle(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Align(
          alignment: Alignment.centerLeft,
          child: BackButton(
            color: textBarColor,
            onPressed: () {
              isFirstStep
                  ? Navigator.pop(context)
                  : _onPressBackButton(context);
            },
          ),
        ),
        Text(
          getFormTitle(),
          style: TextStyle(color: textBarColor),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: IconButton(
            color: textBarColor,
            icon: Icon(Icons.close),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }

  Widget buildFormWizardBody(BuildContext context) {
    return Column(
      children: [
        _buildFormTitle(context),
        Container(
          margin: EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            children: <Widget>[
              _buildFormProgressBar(context, currentStep),
            ],
          ),
        ),
        Expanded(
            child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                margin: EdgeInsets.symmetric(horizontal: 16.0),
                child: _buildFormCurrentView(context, currentStep),
              ),
            ],
          ),
        )),
        _buildFormNextButton(context)
      ],
    );
  }

  Widget _buildFormProgressBar(BuildContext context, int step) {
    return Container(
        padding: EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            border: Border.all(
              color: Color(0xFFE9EEF6),
              style: BorderStyle.solid,
              width: 1.0,
            ),
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: LinearProgressIndicator(
            value: progress,
            valueColor: new AlwaysStoppedAnimation<Color>(Color(0xFF12C869)),
            backgroundColor: Color(0xFFE9EEF6),
          ),
        ));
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
    return Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 16.0, horizontal: 16.0),
        child: ButtonTheme(
          minWidth: MediaQuery.of(context).size.width,
          height: 50,
          child: _buildButtonComponent(context),
        ),
      ),
    );
  }

  Widget _buildButtonComponent(BuildContext context) {
    return GradientButton(
      borderRadius: BorderRadius.circular(32.0),
      child: loading
          ? FittedBox(
              child: SpinKitThreeBounce(
                  size: 30, color: Colors.white.withAlpha(100)),
            )
          : Text("Continuar",
              style: Theme.of(context)
                  .textTheme
                  .bodyText2
                  .copyWith(color: Colors.white, fontSize: 16.0)),
      startColor: Theme.of(context).primaryColor,
      endColor: Theme.of(context).accentColor,
      onPressed: () {
        if (!loading) {
          _onPressNextButton(context);
        }
      },
    );
  }
}
