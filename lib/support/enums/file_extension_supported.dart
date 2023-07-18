enum FileExtensionsSupported {
  pdf,
  png,
  jpeg,
  jpg;

  String get mimePrefix {
    switch (this) {
      case FileExtensionsSupported.pdf:
        return _prefix('application/pdf');
      case FileExtensionsSupported.png:
        return _prefix('image/png');
      case FileExtensionsSupported.jpeg:
        return _prefix('image/jpeg');
      case FileExtensionsSupported.jpg:
        return _prefix('image/jpg');
    }
  }

  static List<String> get listOfExtensions {
    return FileExtensionsSupported.values.map((value) => value.name).toList();
  }

  String _prefix(String mime) {
    return 'data:$mime;base64,';
  }
}
