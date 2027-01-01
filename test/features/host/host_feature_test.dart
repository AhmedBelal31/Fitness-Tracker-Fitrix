import 'package:fitrix/features/host/presentation/cubits/host_cubit.dart';
import 'package:fitrix/features/host/presentation/cubits/host_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HostCubit', () {
    test('starts at tab 0, switches tabs, and resets to home', () {
      final cubit = HostCubit();
      addTearDown(cubit.close);

      expect(cubit.state, const HostState(0));

      cubit.changeTab(2);
      expect(cubit.state, const HostState(2));

      cubit.resetToHome();
      expect(cubit.state, const HostState(0));
    });
  });
}
