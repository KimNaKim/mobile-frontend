import 'package:flutter/material.dart';
import '../components/gallery_list_view.dart';
import '../models/gallery_item.dart';

class CampingScreen extends StatelessWidget {
  const CampingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const GalleryListView(items: campingItems);
  }
}
