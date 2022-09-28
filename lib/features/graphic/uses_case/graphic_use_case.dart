import 'package:flutter/foundation.dart';

import '../../../api/routes/graphic_routes.dart';
import '../../../models/graphic.dart';
import '../../../models/server_error.dart';

typedef Failure = void Function(ServerError error);
typedef Success = void Function(List<Graphic> graphic);

abstract class GraphicUseCaseProtocol {
  void execute({String month, String year, Success success, Failure failure});
}

class GraphicUseCase extends GraphicUseCaseProtocol {
  GraphicRoutesProtocol routes;

  GraphicUseCase({@required this.routes});

  @override
  void execute({String month, String year, Success success, Failure failure}) {
    routes.getInvoicing(
      month: month,
      year: year,
      success: (result) {
        try {
          final list = List<Graphic>.from(result.map((month) => Graphic.fromMap(month)));

          success?.call(list);
        } on Error catch (error) {
          failure?.call(error.asInternalError());
        }
      },
      failure: (error) {
        failure?.call(error.asServerError());
      },
    );
  }
}
