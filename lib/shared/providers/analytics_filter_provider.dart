import 'package:caveo/shared/repositories/query_parameters.dart';
import 'package:flutter/foundation.dart';
import 'package:caveo/shared/utils/datetime_util.dart';

class AnalyticsFilterProvider extends ChangeNotifier {
  DateTime _start = DateTime.now();
  DateTime _end = DateTime.now();

  DateTime get start {
    return _start;
  }

  DateTime get end {
    return _end;
  }

  change({DateTime start, DateTime end}) {
    _start = start ?? _start;
    _end = end ?? _end;
    notifyListeners();
  }

  Future<void> refresh() async {
    notifyListeners();
    await Future.delayed(const Duration(seconds: 2));
  }

QueryParameters toQueryParameters() {
    Map<String, dynamic> paramsMap = {};

    if(this.start != null) paramsMap["start"] = this.start.toIsoMonthString();
    if(this.end != null) paramsMap["end"] = this.end.toIsoMonthString();
    
    return QueryParameters(params: paramsMap);
  }
}