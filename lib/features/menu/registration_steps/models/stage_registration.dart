enum StageState { concluded, working, notCompleted }

class StageRegistration {
  final String title;
  final String iconName;
  final StageState state;

  StageRegistration({required this.title, required this.iconName, required this.state});
}
