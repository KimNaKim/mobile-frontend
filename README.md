# Gallery App

Flutter와 Riverpod을 활용한 간단한 갤러리 애플리케이션입니다. 캠핑과 여행이라는 두 가지 테마의 갤러리를 제공하며, 상태 관리를 통해 동적인 화면 전환을 구현했습니다.

## 주요 기능

- **테마별 갤러리**: 캠핑과 여행 갤러리 화면 제공
- **동적 네비게이션**: Riverpod을 활용한 상태 기반 화면 전환 (Single Page 구조)
- **재사용 가능한 컴포넌트**: 공통 `GalleryListView`를 통한 UI 일관성 유지
- **동적 AppBar**: 현재 화면 상태에 따라 자동으로 변경되는 타이틀

## 기술 스택

- **Framework**: Flutter
- **State Management**: [Riverpod](https://riverpod.dev/) (NotifierProvider 사용)
- **Icons**: Cupertino Icons

## 프로젝트 구조

```text
lib/
 ├── main.dart                # 앱의 진입점 및 메인 UI (MyHomePage)
 ├── models/
 │    └── gallery_item.dart   # 데이터 모델 및 목업 데이터
 ├── providers/
 │    └── screen_provider.dart # 화면 상태 관리용 NotifierProvider
 ├── components/
 │    └── gallery_list_view.dart # 공용 리스트 뷰 위젯
 └── screens/
      ├── camping_screens.dart # 캠핑 갤러리 화면 위젯
      └── travel_screens.dart  # 여행 갤러리 화면 위젯
```

## 시작하기

### 의존성 설치

```bash
flutter pub get
```

### 앱 실행

```bash
flutter run
```

## 구현 상세

1. **상태 관리 (Riverpod)**:
   - `ScreenType` (home, camping, travel) 이넘을 통해 현재 화면을 정의합니다.
   - `ScreenNotifier` 클래스에서 `setScreen` 메서드를 통해 상태를 변경합니다.
   - `main.dart`에서는 `ref.watch`를 사용하여 상태 변화에 따라 `body` 위젯과 `appBarTitle`을 실시간으로 갱신합니다.

2. **데이터 모델링**:
   - `GalleryItem` 클래스를 통해 이미지 경로, 제목, 설명을 구조화했습니다.
   - 각 테마에 맞는 정적 데이터 리스트를 제공합니다.

3. **UI 컴포넌트**:
   - `GalleryListView`는 `ListView.builder`와 `Card` 위젯을 사용하여 효율적이고 깔끔한 리스트 UI를 제공합니다.
