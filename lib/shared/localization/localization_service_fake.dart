import 'package:result_dart/result_dart.dart';
import 'localization_service.dart';

class LocalizationServiceFake implements LocalizationService {
  @override
  AsyncResult<List<LocalizationServiceCitiesOutput>> getCities() async {
    await Future.delayed(const Duration(seconds: 1));
    final List<LocalizationServiceCitiesOutput> fakeData = [
      const LocalizationServiceCitiesOutput(
        id: '1',
        name: 'São Paulo',
        uf: LocalizationServiceStateOutput(
          id: '1',
          name: 'São Paulo',
          acronym: 'SP',
          isSupported: true,
        ),
        isSupported: true,
        addressType: [],
      ),
      const LocalizationServiceCitiesOutput(
        id: "2",
        name: 'Rio de Janeiro',
        uf: LocalizationServiceStateOutput(
          id: "2",
          name: 'Rio de Janeiro',
          acronym: 'RJ',
          isSupported: true,
        ),
        isSupported: true,
        addressType: [],
      ),
      const LocalizationServiceCitiesOutput(
        id: "3",
        name: 'Belo Horizonte',
        uf: LocalizationServiceStateOutput(
          id: "3",
          name: 'Minas Gerais',
          acronym: 'MG',
          isSupported: false,
        ),
        isSupported: false,
        addressType: [],
      ),
      const LocalizationServiceCitiesOutput(
        id: "4",
        name: 'Salvador',
        uf: LocalizationServiceStateOutput(
          id: "4",
          name: 'Bahia',
          acronym: 'BA',
          isSupported: true,
        ),
        isSupported: true,
        addressType: [],
      ),
      const LocalizationServiceCitiesOutput(
        id: "5",
        name: 'Curitiba',
        uf: LocalizationServiceStateOutput(
          id: "5",
          name: 'Paraná',
          acronym: 'PR',
          isSupported: true,
        ),
        isSupported: true,
        addressType: [],
      ),
    ];

    return Success(fakeData);
  }
}
