import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

import '../../widgets/custom_appbar.dart';
import 'video_player_widget.dart';

class MediaViewer extends StatefulWidget {
  final List<String> url;
  final bool isVideo;
  final String tag;
  final int initialIndex;

  const MediaViewer(
      {super.key,
      required this.url,
      required this.isVideo,
      required this.tag,
      required this.initialIndex});

  @override
  State<MediaViewer> createState() => _MediaViewerState();
}

class _MediaViewerState extends State<MediaViewer> {
  late PageController _pageController;
  late int _currentIndex;
  late int _imageCount;
  @override
  void initState() {
    _imageCount = widget.url.length;
    _currentIndex = widget.initialIndex;
    _pageController = PageController(initialPage: _currentIndex);
    super.initState();
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentIndex = index % _imageCount;
    });
  }

  @override
  Widget build(BuildContext context) {
    print('URL: ${widget.url}, isVideo: ${widget.isVideo}, tag: ${widget.tag}');
    return Scaffold(
      appBar: CustomAppbar.customAppBar(title: '', isBackButton: true),
      backgroundColor: Colors.black,
      body: Center(
        child: Container(
          child: widget.isVideo
              ? Hero(
                  tag: widget.tag,
                  child: VideoPlayerWidget(
                      videoUrl: widget.url[widget.initialIndex]))
              : PageView.builder(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  itemBuilder: (context, index) {
                    final circularIndex = index % _imageCount;
                    final url = widget.url[circularIndex];

                    return Center(
                      child: Hero(
                        tag: 'gallery-${widget.initialIndex}',
                        child: PhotoView(
                          loadingBuilder: (context, event) {
                            return Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                value: event == null
                                    ? null
                                    : event.cumulativeBytesLoaded /
                                        (event.expectedTotalBytes ?? 1),
                              ),
                            );
                          },
                          imageProvider: NetworkImage(url),
                          backgroundDecoration:
                              const BoxDecoration(color: Colors.black),
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
