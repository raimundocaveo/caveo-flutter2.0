enum StageState { concluded, working, notCompleted }

class StageRegistration {
  String title;
  String iconName;
  StageState state;

  StageRegistration({this.title, this.iconName, this.state});
}
