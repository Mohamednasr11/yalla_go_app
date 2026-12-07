import 'package:flutter_riverpod/legacy.dart';
import 'package:yalla_go_app/yalla_go/features/customer/riverpod/state.dart';

class BottomRiverPod extends StateNotifier<BottomNavState> {
  BottomRiverPod() : super(const BottomNavState());

  // method to update the state
  Future<void> updateIndexChange(int index) async {
    state = state.copyWith(index: index, isLoading: true);
    await Future<void>.delayed(const Duration(seconds: 2));
    state = state.copyWith(isLoading: false);
  }
}

final navProvider = StateNotifierProvider<BottomRiverPod, BottomNavState>(
  (ref) => BottomRiverPod(),
);
