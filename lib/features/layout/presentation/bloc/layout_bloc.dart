import 'package:flutter_bloc/flutter_bloc.dart';
import 'layout_event.dart';
import 'layout_state.dart';

class LayoutBloc extends Bloc<LayoutEvent, LayoutState> {
  LayoutBloc() : super(LayoutState.initial()) {
    on<ChangeTabEvent>((event, emit) {
      emit(state.copyWith(tabIndex: event.tabIndex));
    });

    on<ToggleRoleEvent>((event, emit) {
      final nextRole = state.role == AppRole.member ? AppRole.coach : AppRole.member;
      emit(state.copyWith(role: nextRole));
    });

    on<ToggleNavigationStyleEvent>((event, emit) {
      final nextStyle = state.navigationStyle == NavigationStyle.standard
          ? NavigationStyle.floating
          : NavigationStyle.standard;
      emit(state.copyWith(navigationStyle: nextStyle));
    });

    on<SetDashboardEvent>((event, emit) {
      emit(state.copyWith(
        role: event.role,
        navigationStyle: event.navigationStyle,
        tabIndex: 0,
      ));
    });
  }
}
