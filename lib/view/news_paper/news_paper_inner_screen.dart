import 'package:finq/core/colors/color_resources.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

class NewsPaperInnerScreen extends StatefulWidget {
  const NewsPaperInnerScreen({super.key, required this.pdfUrl});
  final String pdfUrl;

  @override
  State<NewsPaperInnerScreen> createState() => _NewsPaperInnerScreenState();
}

class _NewsPaperInnerScreenState extends State<NewsPaperInnerScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorResources.colorWhite,
      appBar: CustomAppbar.customAppBar(title: 'News Paper'),
      body: SfPdfViewer.network('${HttpUrls.newsImageBaseUrl}${widget.pdfUrl}'),
    );
  }
}
