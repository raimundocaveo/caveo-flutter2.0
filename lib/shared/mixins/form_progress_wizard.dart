import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../../support/styles/app_colors.dart';
import '../../support/styles/app_fonts.dart';
import '../../support/styles/application_colors.dart';
import '../components/gradient_button.dart';

mixin FormProgressWizard {
  int _currentStep = 0;
  bool loading = false;
  bool validResponse = false;
  bool formProgress = false;
  Color textBarColor = ApplicationColors.blackColor;
  final _formKey = GlobalKey<FormState>();

  int get currentStep {
    return _currentStep;
  }

  int get totalSteps {
    final List? pages = getFormWizardWidgets();
    return pages?.length ?? 0;
  }

  double get progress {
    return (currentStep + 1) / (totalSteps);
  }

  bool get isFirstStep {
    return currentStep == 0;
  }

  bool get isFinalStep {
    return currentStep == (totalSteps - 1);
  }

  Widget get labelButton {
    if (loading) {
      return FittedBox(
        child: SpinKitThreeBounce(size: 30, color: Colors.white.withAlpha(100)),
      );
    }
    if (isFinalStep) {
      return Text('Finalizar',
          style: AppFonts.golosTextSemiBold(16, AppColors.white));
    }
    return Text('Continuar',
        style: AppFonts.golosTextSemiBold(16, AppColors.white));
  }

  void _onPressBackButton(BuildContext context) {
    applyState(() {
      resetForm(context);
      _currentStepCondicional;
      initializeForm(context, index: currentStep);
    });
  }

  int get _currentStepCondicional {
    if (_currentStep > 0) {
      return _currentStep--;
    }
    return 0;
  }

  void validateStep({int? index}) {}

  bool preventNextPage({int? index, bool? isFirst, bool? isFinal}) {
    return false;
  }

  Future<bool> isValidForm({int? index}) async {
    return validResponse;
  }

  List<Function(BuildContext context)>? getFormWizardWidgets();

  void onFormSubmit(BuildContext context);

  void onStepSubmit(BuildContext context, {int index});

  void initializeForm(BuildContext context, {int index});

  void resetForm(BuildContext context);

  void applyState(Function callback);

  String getFormTitle();

  Widget buildFormWizardContainer(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ApplicationColors.backgroundAppBarDefault,
        title: Text(
          'Cadastro',
          style: AppFonts.golosTextMedium(17, AppColors.grey01),
        ),
        centerTitle: true,
        elevation: 0,
        leading: BackButton(
          color: textBarColor,
          onPressed: () {
            isFirstStep
                ? Navigator.pop(context, false)
                : _onPressBackButton(context);
          },
        ),
        actions: [
          IconButton(
            color: textBarColor,
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.pop(context, false),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          child: ButtonTheme(
            height: 50,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 15.0),
              child: GradientButton(
                startColor: Theme.of(context).primaryColor,
                endColor: Theme.of(context).colorScheme.secondary,
                borderRadius: BorderRadius.circular(32.0),
                child: labelButton,
                onPressed: () {
                  if (!loading) {
                    _onPressNextButton(context);
                  }
                },
              ),
            ),
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Column(
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xFFE9EEF6),
                      ),
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: LinearProgressIndicator(
                      value: progress,
                      valueColor: const AlwaysStoppedAnimation(
                          ApplicationColors.greenMainButton02),
                      backgroundColor:
                          ApplicationColors.backgroundAppBarDefault,
                    ),
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      child: _buildFormCurrentView(context, currentStep),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFormCurrentView(BuildContext context, int step) {
    final List? widgets = getFormWizardWidgets();
    final builder = widgets?[step];
    if (builder != null) {
      return builder(context);
    } else {
      const Center(child: Text('Vazio'));
    }
    return Container();
  }

  Future<void> _onPressNextButton(BuildContext context) async {
    loading = true;
    _formKey.currentState!.validate();
    _formKey.currentState!.save();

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

    if (!context.mounted) return;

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
}
