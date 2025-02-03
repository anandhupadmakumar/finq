import 'package:finq/view/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: CustomAppbar.customAppBar(title: 'Profile',isBackButton: false),
      body: Column(children: [


        

















      ],),




    );
  }
}