import 'package:flutter/material.dart';

import '../../../../../../../../../design-system/tokens.dart';
import '../../../../../../data/models/get_opening_cities_response.dart';
import 'cities_list_view_item.dart';

class CitiesListView extends StatelessWidget {
  final List<OpeningCity> cities;
  final String selectedCity;
  final Function(OpeningCity) onCityTap;

  const CitiesListView({
    super.key,
    required this.cities,
    required this.selectedCity,
    required this.onCityTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: Tokens.spacing.s16,
      ),
      shrinkWrap: true,
      itemCount: cities.length,
      separatorBuilder: (_, index) => Divider(
        height: 1,
        color: Tokens.colors.neutral.s200,
      ),
      itemBuilder: (_, index) {
        final city = cities[index];

        return CitiesListViewItem(
          title: '${city.name} - ${city.state.name}',
          isSelected: selectedCity == city.id.toString(),
          onTap: () => onCityTap(city),
        );
      },
    );
  }
}
