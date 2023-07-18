import 'package:flutter/foundation.dart';

import '../repositories/query_parameters.dart';
import '../utils/datetime_util.dart';

class AnalyticsFilterProvider extends ChangeNotifier {
  DateTime _start = DateTime.now();
  DateTime _end = DateTime.now();

  DateTime get start {
    return _start;
  }

  DateTime get end {
    return _end;
  }

  change({DateTime? start, DateTime? end}) {
    _start = start ?? _start;
    _end = end ?? _end;
    notifyListeners();
  }

  Future<void> refresh() async {
    notifyListeners();
    await Future.delayed(const Duration(seconds: 1));
  }

  QueryParameters toQueryParameters() {
    var paramsMap = <String, dynamic>{};

    paramsMap['start'] = _start.toIsoDateString();
    paramsMap['end'] = _end.toIsoDateString();

    return QueryParameters(params: paramsMap);
  }
}
