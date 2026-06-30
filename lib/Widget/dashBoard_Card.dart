import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:sizer/sizer.dart';

class DashboardCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final double progress;
  final String value;
  DashboardCard({
    required this.icon,
    required this.title,
    required this.progress,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 25.h,
      width: 45.w,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, size: 4.h, color: Colors.black),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Center(
              child: SizedBox(
                height: 14.5.h,
                child: Stack(
                  alignment: AlignmentGeometry.center,
                  children: [
                    Transform.scale(scale: 2.5,
                      child: CircularProgressIndicator(
                        value: progress,
                        backgroundColor: Colors.red,
                        color: Colors.yellow,
                        strokeWidth: 7.sp,
                      ),
                    ),
                    Text(value,style: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.w600),),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
