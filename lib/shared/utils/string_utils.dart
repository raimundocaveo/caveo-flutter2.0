class StringUtils {
  static String getInitials(String name) {
    if (name.length == 0) return '';
    List<String> splitName = name.split(" ");
    if (splitName.length > 1) {
      return "${splitName[0][0]}${splitName[1][0]}".toUpperCase();
    }
    return "${name[0]}${name[1]}".toUpperCase();
  }

  static String getMonthInitials(String date) {
    String month = date.split(" ")[0];
    return "${month[0].toUpperCase()}${month.substring(1, 3)}";
  }

  static String capitalize(String value) {
    return "${value[0].toUpperCase()}${value.substring(1)}";
  }

  static String getTheFirstTwoWordsOfASentence(String sentence, int size) {
    final words = sentence.split(' ');

    if (words.length == 1) return words.first;

    return '${words.elementAt(0)} ${words.elementAt(1)}';

  }
}
