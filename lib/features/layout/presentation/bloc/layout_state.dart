import 'package:equatable/equatable.dart';

enum AppRole { member, coach }
enum NavigationStyle { standard, floating }

class LayoutState extends Equatable {
  final int tabIndex;
  final AppRole role;
  final NavigationStyle navigationStyle;

  const LayoutState({
    required this.tabIndex,
    required this.role,
    required this.navigationStyle,
  });

  factory LayoutState.initial() {
    return const LayoutState(
      tabIndex: 0,
      role: AppRole.member,
      navigationStyle: NavigationStyle.standard,
    );
  }

  LayoutState copyWith({
    int? tabIndex,
    AppRole? role,
    NavigationStyle? navigationStyle,
  }) {
    return LayoutState(
      tabIndex: tabIndex ?? this.tabIndex,
      role: role ?? this.role,
      navigationStyle: navigationStyle ?? this.navigationStyle,
    );
  }

  @override
  List<Object?> get props => [tabIndex, role, navigationStyle];
}
