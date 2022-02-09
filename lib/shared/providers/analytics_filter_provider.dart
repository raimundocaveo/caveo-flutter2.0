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

    // if(this._start != null) paramsMap["start"] = this._start.toIsoMonthString();
    // if(this._end != null) paramsMap["end"] = this._end.toIsoMonthString();
    if(this._start != null) paramsMap["start"] = this._start.toIsoDateString();
    if(this._end != null) paramsMap["end"] = this._end.toIsoDateString();
    
    return QueryParameters(params: paramsMap);
  }
}