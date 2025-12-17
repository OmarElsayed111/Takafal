import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback? onLogin;
  final VoidCallback? onRegister;
  final VoidCallback? onCases;
  final VoidCallback? onAbout;

  const CustomAppBar({
    super.key,
    this.onLogin,
    this.onRegister,
    this.onCases,
    this.onAbout,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: const Color(0xFF099AD9),
      elevation: 0,
      toolbarHeight: 80.h,
      titleSpacing: 20.w,
      title: Row(
        children: [
          /// Logo / Title
          Text(
            'تكفّل',
            style: TextStyle(
              fontSize: 40.sp,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              fontFamily: 'Almarai',
            ),
          ),

          const Spacer(),

          /// Actions
          Row(
            mainAxisSize: MainAxisSize.min,
            textDirection: TextDirection.rtl,
            children: [
              /// تسجيل دخول
              OutlinedButton(
                onPressed: onLogin,
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  minimumSize: Size(172.w, 50.h),
                ),
                child: Text(
                  'تسجيل دخول',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Almarai',
                  ),
                ),
              ),

              SizedBox(width: 10.w),

              /// حساب جديد
              ElevatedButton(
                onPressed: onRegister,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF42BEFE),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15.r),
                  ),
                  minimumSize: Size(172.w, 50.h),
                ),
                child: Text(
                  'حساب جديد',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Almarai',
                  ),
                ),
              ),

              SizedBox(width: 20.w),

              /// الحالات
              TextButton(
                onPressed: onCases,
                child: Text(
                  'الحالات',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Almarai',
                  ),
                ),
              ),

              SizedBox(width: 10.w),

              /// عن المنصة
              TextButton(
                onPressed: onAbout,
                child: Text(
                  'عن المنصة',
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontFamily: 'Almarai',
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(80.h);
}
