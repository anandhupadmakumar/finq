import 'package:finq/controller/home/home_controller.dart';
import 'package:finq/controller/offers/offers_controller.dart';
import 'package:finq/http/service/http_urls.dart';
import 'package:finq/view/offers/offer_card_widget.dart';
import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../home/widgets/home_section_three.dart';

class OfferScreen extends StatefulWidget {
  const OfferScreen({super.key});

  @override
  State<OfferScreen> createState() => _OfferScreenState();
}

class _OfferScreenState extends State<OfferScreen> {
  final OffersController offersController = Get.put(OffersController());
  @override
  void initState() {
    offersController.offersApi(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppbar.customAppBar(title: 'Offers'),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              GetBuilder<OffersController>(builder: (offerData) {
                return offerData.offerData != null
                    ? Column(
                        children: List.generate(
                            offerData.offerData!.offers.length, (index) {
                          return Container(
                            margin: EdgeInsets.only(top: 20.w),

                            child: Column(
                              children: [
                                EventCard(
                                  imageUrl:
                                      '${HttpUrls.newsImageBaseUrl}${offerData.offerData!.offers[index].image}',
                                  startDate: DateTime.parse(offerData
                                      .offerData!.offers[index].startDate
                                      .toString()),
                                  endDate: DateTime.parse(offerData
                                      .offerData!.offers[index].endDate
                                      .toString()),
                                )
                              ],
                            ),
                            // decoration: BoxDecoration(
                            //     image: DecorationImage(
                            //         fit: BoxFit.cover,
                            //         image: NetworkImage(
                            //             '${HttpUrls.newsImageBaseUrl}${offerData.offerData!.offers[index].image}'))),
                          );
                        }),
                      )
                    : Container();
              }),
              SizedBox(
                height: 20.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
