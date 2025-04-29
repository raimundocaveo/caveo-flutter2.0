import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../../../../design-system/tokens.dart';
import '../../../domain/entities/cities_model.dart';
import '../../../view_models/personal_resume.viewmodel.dart';

class CitieItemWidget extends StatelessWidget {
  final City city;
  final bool isSelected;
  const CitieItemWidget({
    super.key,
    required this.city,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<PersonalResumeViewModel>();
    return ListTile(
      contentPadding: EdgeInsets.zero,
      selected: isSelected,
      selectedColor: Tokens.colors.brand.s700,
      trailing: isSelected
          ? Icon(
              color: Tokens.colors.brand.s700,
              Icons.check,
              size: 16,
            )
          : const SizedBox.shrink(),
      title: Text(
        '${city.name}, ${city.acronym}',
        style: Tokens.typography.paragraph01Medium.copyWith(
          color: isSelected
              ? Tokens.colors.brand.s700
              : Tokens.colors.neutral.s900,
        ),
      ),
      onTap: () {
        viewModel.updateSelectedCity(city);
      },
    );
  }
}
