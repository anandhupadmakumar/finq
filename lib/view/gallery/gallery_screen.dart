import 'package:cached_network_image/cached_network_image.dart';
import 'package:finq/model/home/dashboard_modal.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controller/home/home_controller.dart';
import 'widgets/media_viewer.dart';

class MediaItem {
  final String url;
  final bool isVideo;

  MediaItem({required this.url, required this.isVideo});
}

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({
    super.key,
  });

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  final HomeController controller = Get.put(HomeController());
  List<MediaItem> mediaList = [];

//   [

  @override
  void initState() {
    mediaList = controller.dashboardData!.galleries.map((e) {
      return MediaItem(
        url: 'https://finq.dishasoft.com/${e.image}',
        isVideo: false,
      );
    }).toList();
    controller.dashBoardApi(context);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar.customAppBar(title: 'Gallery', isBackButton: true),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: mediaList.length,
        shrinkWrap: true,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          final media = mediaList[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MediaViewer(
                    url: mediaList.map((e) => e.url).toList(),
                    isVideo: media.isVideo,
                    tag: 'media_$index',
                    initialIndex: index,
                  ),
                ),
              );
            },
            child: Hero(
              tag: 'media_$index',
              child: Stack(
                children: [
                  ClipRRect(
                    child: CachedNetworkImage(
                      imageUrl: media.url,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                  if (media.isVideo)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.play_arrow,
                            color: Colors.white, size: 20),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
