import 'package:finq/controller/profile/profile_controller.dart';
import 'package:finq/view/offers/offer_screen.dart';
import 'package:finq/view/our_team/our_team_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../view/blogs/blogs_screen.dart';
import '../../view/events/event_screen.dart';

ProfileController profileController = Get.put(ProfileController());

List<Map<String, dynamic>> homeData = [
  {
    'title': 'Our Team',
    'icon': Icons.group,
    'function': () {
      Get.to(() => const OurTeamScreen());
    }
  },
  {
    'title': 'Events',
    'icon': Icons.event,
    'function': () {
      Get.to(() => EventScreen());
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
      Get.to(() => const BlogsScreen());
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
