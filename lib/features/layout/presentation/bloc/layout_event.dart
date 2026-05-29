import 'package:equatable/equatable.dart';
import 'layout_state.dart';

abstract class LayoutEvent extends Equatable {
  const LayoutEvent();

  @override
  List<Object?> get props => [];
}

class ChangeTabEvent extends LayoutEvent {
  final int tabIndex;

  const ChangeTabEvent(this.tabIndex);

  @override
  List<Object?> get props => [tabIndex];
}

class ToggleRoleEvent extends LayoutEvent {
  const ToggleRoleEvent();
}

class ToggleNavigationStyleEvent extends LayoutEvent {
  const ToggleNavigationStyleEvent();
}

class SetDashboardEvent extends LayoutEvent {
  final AppRole role;
  final NavigationStyle navigationStyle;

  const SetDashboardEvent({required this.role, required this.navigationStyle});

  @override
  List<Object?> get props => [role, navigationStyle];
}
