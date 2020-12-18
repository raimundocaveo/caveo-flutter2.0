class StringUtils {
  static String getInitials(String name) {
    List<String> splitName = name.split(" ");
    if (splitName.length > 1) {
      return "${splitName[0][0]}${splitName[1][0]}".toUpperCase();
    }
    return "${name[0]}${name[1]}".toUpperCase();
  }
}
