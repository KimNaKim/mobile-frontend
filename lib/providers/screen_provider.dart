import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. 보여줄 화면의 종류를 나타내는 Enum 정의
enum ScreenType { home, camping, travel }

// 2. Notifier 클래스 정의
class ScreenNotifier extends Notifier<ScreenType> {
  @override
  ScreenType build() {
    // 초기값 설정
    return ScreenType.home;
  }

  // 상태를 변경하는 메서드
  void setScreen(ScreenType type) {
    state = type;
  }
}

// 3. NotifierProvider 정의
final screenProvider = NotifierProvider<ScreenNotifier, ScreenType>(() {
  return ScreenNotifier();
});
