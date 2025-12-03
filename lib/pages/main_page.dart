import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_application_3/constants/text_styles_value.dart';
import 'package:flutter_application_3/constants/colors.dart';
import 'package:flutter_application_3/pages/profile_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Main Page',
          style: AppTextStyles.px12blue,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'You have successfully registered!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18.sp, color: AppColors.black),
            ),
            SizedBox(height: 24.h),

            // Кнопка для Лабы 10
            SizedBox(
              height: 48.h,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.darkGreen,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProfilePage(),
                    ),
                  );
                },
                child: Text(
                  'Open Lab 10 Profile Page',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 16.sp,
                  ),
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // Пример второй кнопки (можно потом под логин/логаут использовать)
            SizedBox(
              height: 48.h,
              child: OutlinedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Here can be another action'),
                    ),
                  );
                },
                child: Text(
                  'Another action',
                  style: TextStyle(fontSize: 14.sp),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

