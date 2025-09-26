import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:get/get.dart';

// Replace this with your actual image loader
Widget customCachedImageNetwork({
  required String imgUrl,
  required double width,
  required double height,
  double borderRadius = 0,
}) {
  return ClipRRect(
    borderRadius: BorderRadius.circular(borderRadius.r),
    child: Image.network(
      imgUrl,
      width: width,
      height: height,
      fit: BoxFit.cover,
    ),
  );
}

class EventCard extends StatefulWidget {
  final String imageUrl;
  final DateTime startDate;
  final DateTime endDate;

  const EventCard({
    super.key,
    required this.imageUrl,
    required this.startDate,
    required this.endDate,
  });

  @override
  State<EventCard> createState() => _EventCardState();
}

class _EventCardState extends State<EventCard> {
  late Duration remaining;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    remaining = widget.endDate.difference(DateTime.now());
    _startCountdown();
  }

  void _startCountdown() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      if (mounted) {
        setState(() {
          remaining = widget.endDate.difference(now);
          if (remaining.isNegative) {
            _timer?.cancel();
            remaining = Duration.zero;
          }
        });
      }
    });
  }

  String _formatDuration(Duration duration) {
    final d = duration.inDays;
    final h = duration.inHours % 24;
    final m = duration.inMinutes % 60;
    final s = duration.inSeconds % 60;
    return '${d}d ${h}h ${m}m ${s}s';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('MMM dd, yyyy');

    return Container(
      margin: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10.r,
            offset: Offset(0, 4.h),
          )
        ],
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          customCachedImageNetwork(
            imgUrl: widget.imageUrl,
            width: 1.sw,
            height: 250.h,
            borderRadius: 16,
          ),
          Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _DateLabel(
                    label: "Start", date: dateFormat.format(widget.startDate)),
                _DateLabel(
                    label: "End", date: dateFormat.format(widget.endDate)),
              ],
            ),
          ),
          Divider(thickness: 1, height: 1.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: Row(
              children: [
                Icon(Icons.timer_outlined, color: Colors.red, size: 22.sp),
                SizedBox(width: 8.w),
                Text(
                  remaining > Duration.zero
                      ? "Ends in ${_formatDuration(remaining)}"
                      : "Event Ended",
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );
  }
}

class _DateLabel extends StatelessWidget {
  final String label;
  final String date;

  const _DateLabel({
    super.key,
    required this.label,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14.sp,
            color: Colors.black,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          date,
          style: TextStyle(
            fontSize: 13.sp,
            color: Colors.grey[600],
          ),
        ),
      ],
    );
  }
}
