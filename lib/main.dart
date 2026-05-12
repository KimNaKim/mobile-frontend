import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'screens/camping_screens.dart';
import 'screens/travel_screens.dart';
import 'providers/screen_provider.dart';

void main() {
  // ProviderScope로 앱의 최상위 위젯을 감싸주어 Riverpod 활성화
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'exam',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: '시험 결과'),
    );
  }
}

// StatelessWidget 대신 ConsumerWidget 사용
class MyHomePage extends ConsumerWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch를 통해 현재 선택된 화면 상태를 구독
    final currentScreen = ref.watch(screenProvider);

    // 상태에 따라 body 위젯과 AppBar 타이틀을 결정하는 로직
    Widget bodyWidget;
    String appBarTitle;

    switch (currentScreen) {
      case ScreenType.camping:
        bodyWidget = const CampingScreen();
        appBarTitle = '캠핑 갤러리';
        break;
      case ScreenType.travel:
        bodyWidget = const TravelScreen();
        appBarTitle = '여행 갤러리';
        break;
      case ScreenType.home:
      default:
        bodyWidget = const Center(child: Text('상단 아이콘을 눌러주세요.'));
        appBarTitle = title; // 기본값: '시험 결과'
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(appBarTitle),
        actions: [
          IconButton(
            // ref.read를 사용하여 상태 변경 (캠핑)
            onPressed: () {
              ref.read(screenProvider.notifier).setScreen(ScreenType.camping);
            }, 
            icon: const Icon(CupertinoIcons.bag_fill),
          ),
          const SizedBox(width: 15),
          IconButton(
            // ref.read를 사용하여 상태 변경 (여행)
            onPressed: () {
              ref.read(screenProvider.notifier).setScreen(ScreenType.travel);
            }, 
            icon: const Icon(CupertinoIcons.map),
          ),
          const SizedBox(width: 15),
        ],
      ),
      body: bodyWidget, 
    );
  }
}
