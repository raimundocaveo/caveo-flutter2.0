class EditableFormArgument<T> {
  T value;
  bool isEditable = false;

  EditableFormArgument({
    required this.value,
    bool? isEditable,
  }) {
    this.isEditable = isEditable ?? false;
  }
}
