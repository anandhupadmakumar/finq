import 'package:finq/view/offers/offer_screen.dart';
import 'package:finq/view/our_team/our_team_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

List<Map<String, dynamic>> homeData = [
  {
    'title': 'Our Team',
    'icon': Icons.group,
    'function': () {
      Get.to(() => OurTeamScreen());
    }
  },
  {
    'title': 'Events',
    'icon': Icons.event,
    'function': () {
      Get.to(() => OurTeamScreen());
    }
  },
  {
    'title': 'Offers',
    'icon': Icons.local_offer_sharp,
    'function': () {
      Get.to(() => OfferScreen());
    }
  },
  {
    'title': 'Blogs',
    'icon': Icons.article,
    'function': () {
      Get.to(() => OurTeamScreen());
    }
  },
  // {
  //   'title': 'FINQ Partners',
  //   'icon': Icons.handshake_outlined,
  // },
  // {
  //   'title': 'Presidents Message',
  //   'icon': Icons.interpreter_mode,
  // },
  // {
  //   'title': 'Our Presidents/Founders',
  //   'icon': Icons.group,
  // },
  // {
  //   'title': 'Well Wishes',
  //   'icon': Icons.group,
  // },
];
