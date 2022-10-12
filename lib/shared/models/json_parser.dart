class JsonParser {
  // static tryCast<T>(dynamic x, {T defaultValue}) {
  //   if (x is String) {
  //     if (T == int || T == double) {
  //       return num.tryParse(x) as T ?? defaultValue;
  //     } else if (T == DateTime) {
  //       return DateTime.tryParse(x) as T ?? defaultValue;
  //     } else if (T == bool) {
  //       return x == 'true';
  //     }
  //   } else if (x is int) {
  //     if (T == bool) {
  //       return x != 0;
  //     }
  //   }
  //   try {
  //     return (x as T) ?? defaultValue;
  //   } on TypeError catch (e) {
  //     print('TypeError: $x to $T: ${e.toString()}');
  //     return defaultValue;
  //   }
  // }

  // static T getValueAs<T>(Map<String, dynamic> json, String key,
  //     {T defaultValue,
  //     T Function(Map<String, dynamic>) constructor,
  //     dynamic Function(Map<String, dynamic>) itemConstructor}) {
  //   if (json.containsKey(key)) {
  //     final dynamic value = json[key];
  //     if (value is T)
  //       return json[key] as T;
  //     else if (value is Map && constructor != null)
  //       return constructor(value);
  //     else if (value is List &&
  //         constructor != null &&
  //         itemConstructor != null) {
  //       T result = constructor(json);
  //       json[key].forEach((v) {
  //         (result as List).add(itemConstructor(v));
  //       });
  //       return result;
  //     } else
  //       return tryCast<T>(json[key], defaultValue: defaultValue);
  //   }
  //   return defaultValue;
  // }
}
