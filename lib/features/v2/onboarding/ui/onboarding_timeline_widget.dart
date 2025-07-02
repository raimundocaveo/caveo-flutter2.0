import 'package:flutter/material.dart';
import 'package:timelines_plus/timelines_plus.dart';

import '../../../../design-system/tokens.dart';
import '../data/models/onboarding_enums.dart';

class OnboardingTimelineWidget extends StatelessWidget {
  final OpeningStep? currentStep;

  const OnboardingTimelineWidget({
    super.key,
    required this.currentStep,
  });

  @override
  Widget build(BuildContext context) {
    final timelineItems = [
      _TimelineItemData(
          title: 'Documentação para abrir sua empresa e conta PJ Inteligente',
          description:
              'É rapidinho! Você só vai precisar ter em mãos um documento de identificação, como CNH ou RG, e confirmar alguns dados.',
          step: OpeningStep.userDocumentsCollecting,
          alternateStep: OpeningStep.companyDocumentsCollecting,
          isCompleted: (currentStep?.index ?? -1) > 0),
      _TimelineItemData(
        title: 'Agendar emissão do Certificado Digital',
        step: OpeningStep.digitalCertificateNaturalPerson,
        isCompleted: (currentStep?.index ?? -1) > 2,
      ),
      _TimelineItemData(
        title: 'Emissão do Certificado Digital',
        step: OpeningStep.digitalCertificateNaturalPersonIssued,
        isCompleted: (currentStep?.index ?? -1) > 3,
      ),
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: Tokens.spacing.s24,
        horizontal: Tokens.spacing.s16,
      ),
      decoration: BoxDecoration(
        color: Tokens.colors.neutral.s50,
        borderRadius: BorderRadius.circular(Tokens.borderRadius.r16),
      ),
      constraints: const BoxConstraints(
        minWidth: double.infinity,
      ),
      child: Stack(
        children: [
          _buildVerticalLine(),
          Column(
            children: _buildTimelineItemsWithDividers(timelineItems),
          ),
        ],
      ),
    );
  }

  Widget _buildVerticalLine() {
    return Positioned(
      left: 11.0,
      top: 12.0,
      bottom: 12.0,
      width: 2.0,
      child: Container(
        color: Tokens.colors.neutral.s300,
      ),
    );
  }

  List<Widget> _buildTimelineItemsWithDividers(List<_TimelineItemData> items) {
    final widgets = <Widget>[];

    for (var i = 0; i < items.length; i++) {
      widgets.add(_buildTimelineItem(items[i], i));

      if (i < items.length - 1) {
        widgets.add(_buildDivider());
      }
    }

    return widgets;
  }

  Widget _buildDivider() {
    return Divider(
      color: Tokens.colors.neutral.s100,
      height: Tokens.spacing.s16,
      indent: Tokens.spacing.s40,
    );
  }

  Widget _buildTimelineItem(_TimelineItemData item, int index) {
    final isActive = _isStepActive(item.step, item.alternateStep);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _TimelineDotIndicator(
            isActive: isActive, isCompleted: item.isCompleted),
        SizedBox(width: Tokens.spacing.s16),
        Expanded(
          child: _TimelineContentItem(
            isCompleted: item.isCompleted,
            title: item.title,
            description: item.description,
          ),
        ),
      ],
    );
  }

  bool _isStepActive(OpeningStep step, OpeningStep? alternateStep) {
    if (currentStep == step) return true;
    if (alternateStep != null && currentStep == alternateStep) return true;
    return false;
  }
}

class _TimelineDotIndicator extends StatelessWidget {
  final bool isActive;
  final bool isCompleted;

  const _TimelineDotIndicator({
    required this.isActive,
    required this.isCompleted,
  });

  DotIndicator getDot() {
    return DotIndicator(
      size: 24.0,
      color: isActive
          ? Tokens.colors.brand.s500.withOpacity(0.10)
          : Tokens.colors.neutral.s50,
      border: Border.all(
        color: isActive
            ? Tokens.colors.brand.s500.withOpacity(0.10)
            : Tokens.colors.neutral.s300,
        width: 2.0,
      ),
      child: isActive ? _buildActiveIndicator() : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: 24.0,
        child: isCompleted
            ? DotIndicator(
                size: 24.0,
                color: Tokens.colors.success.s500,
                child: Icon(
                  size: 12.0,
                  Icons.check,
                  color: Tokens.colors.neutral.s50,
                ),
              )
            : getDot());
  }

  Widget _buildActiveIndicator() {
    const outerSize = 24.0;
    const middleSize = 14.0;
    const dotSize = 4.0;

    return Container(
      width: outerSize,
      height: outerSize,
      decoration: BoxDecoration(
        color: Tokens.colors.brand.s500.withOpacity(0.10),
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Container(
          width: middleSize,
          height: middleSize,
          decoration: BoxDecoration(
            color: Tokens.colors.neutral.s100,
            shape: BoxShape.circle,
            border: Border.all(
              color: Tokens.colors.brand.s500,
              width: 2.0,
            ),
          ),
          child: Center(
            child: Container(
              width: dotSize,
              height: dotSize,
              decoration: BoxDecoration(
                color: Tokens.colors.brand.s500,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TimelineContentItem extends StatelessWidget {
  final String title;
  final String? description;
  final bool isCompleted;

  const _TimelineContentItem({
    required this.title,
    this.description,
    required this.isCompleted,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Tokens.typography.heading02Bold
              .copyWith(color: Tokens.colors.neutralDark.s500),
        ),
        if (description != null)
          Padding(
            padding: const EdgeInsets.only(top: 4.0),
            child: Text(
              description!,
              style: Tokens.typography.paragraph02Regular
                  .copyWith(color: Tokens.colors.neutralDark.s500),
            ),
          ),
      ],
    );
  }
}

class _TimelineItemData {
  final String title;
  final String? description;
  final OpeningStep step;
  final OpeningStep? alternateStep;
  final bool isCompleted;

  const _TimelineItemData({
    required this.title,
    this.description,
    required this.step,
    this.alternateStep,
    this.isCompleted = false,
  });
}
