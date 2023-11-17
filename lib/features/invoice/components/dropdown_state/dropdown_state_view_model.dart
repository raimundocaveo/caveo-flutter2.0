import '../../../../support/utils/constants.dart';
import '../../models/state.dart';
import 'dropdown_state_view.dart';

abstract class DropdownStateViewModelDelegate {
  void updateDropdownState(State? state);
}

class DropdownStateViewModel extends DropdownStateViewModelProtocol {
  State? _state;
  final List<State> states;
  final DropdownStateViewModelDelegate delegate;

  DropdownStateViewModel({
    required this.states,
    required this.delegate,
  });

  @override
  String get initialValue {
    return states.elementAt(Constants.saoPauloPositionList).name;
  }

  @override
  List<String> get statesNames => states.map((state) => state.name).toList();

  @override
  void updateState(String? name) {
    _state = states.firstWhere((element) => element.name == name);
    delegate.updateDropdownState(_state);
  }
}
