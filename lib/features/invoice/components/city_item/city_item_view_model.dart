import '../../models/city.dart';
import 'city_item_view.dart';

abstract class CityItemViewModelDelegate {
  void didTapCity(City city);
}

class CityItemViewModel extends CityItemViewModelProtocol {
  final City city;
  final CityItemViewModelDelegate delegate;

  CityItemViewModel({
    required this.city,
    required this.delegate,
  });

  @override
  String get cityName => city.name;

  @override
  String get state => city.uf;

  @override
  void didTapCity() {
    delegate.didTapCity(city);
  }
}
