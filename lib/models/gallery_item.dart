class GalleryItem {
  final String title;
  final String description;
  final String imagePath;

  const GalleryItem({
    required this.title,
    required this.description,
    required this.imagePath,
  });
}

// 캠핑 갤러리용 데이터 리스트
const List<GalleryItem> campingItems = [
  GalleryItem(
    title: '캠핑 배낭',
    description: '어디든지 떠날 수 있는 튼튼한 배낭입니다.',
    imagePath: 'assets/bag.jpeg',
  ),
  GalleryItem(
    title: '캠핑용 의류',
    description: '활동하기 편안한 캠핑 전문 의류입니다.',
    imagePath: 'assets/cloth.jpeg',
  ),
  GalleryItem(
    title: '캠핑 텐트',
    description: '아늑한 휴식을 제공하는 프리미엄 텐트입니다.',
    imagePath: 'assets/tent.jpg',
  ),
];

// 여행 갤러리용 데이터 리스트
const List<GalleryItem> travelItems = [
  GalleryItem(
    title: '아름다운 꽃',
    description: '여행지에서 만난 화사한 꽃들입니다.',
    imagePath: 'assets/flower.jpg',
  ),
  GalleryItem(
    title: '설산의 풍경',
    description: '눈 덮인 산의 웅장한 모습입니다.',
    imagePath: 'assets/snow.jpg',
  ),
  GalleryItem(
    title: '바다 여행',
    description: '푸른 바다가 보이는 멋진 휴양지입니다.',
    imagePath: 'assets/ocean.jpg',
  ),
];
