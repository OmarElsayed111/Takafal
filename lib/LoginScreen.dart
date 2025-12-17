import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:takafal/CustomAppBar.dart';
import 'package:takafal/CustomTextField.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD0D0D1),

      /// AppBar Reusable
      appBar: CustomAppBar(
        onLogin: () {},
        onRegister: () {},
        onCases: () {},
        onAbout: () {},
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: Card(
            color: const Color(0xFFE7E7E8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(50.r),
            ),
            child: SizedBox(
              width: 978.w,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: 56.h),

                    /// العنوان
                    Text(
                      'مرحبًا بعودتك',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Almarai',
                        fontWeight: FontWeight.bold,
                        fontSize: 60.sp,
                        color: const Color(0xFF099AD9),
                      ),
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      'سجّل دخولك لمتابعة الحالات\nوالتبرع بسهولة',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Almarai',
                        fontWeight: FontWeight.bold,
                        fontSize: 40.sp,
                        color: const Color(0xFF41BFFE),
                      ),
                    ),

                    SizedBox(height: 67.h),

                    /// البريد الإلكتروني
                    CustomTextField(hintText: 'البريد الإلكتروني'),

                    SizedBox(height: 25.h),

                    /// كلمة السر
                    CustomTextField(
                      hintText: 'كلمة السر',
                      obscureText: _obscurePassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                      ),
                    ),

                    SizedBox(height: 15.h),

                    /// نسيت كلمة السر؟
                    SizedBox(
                      width: 753.w,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            'نسيت كلمة السر؟',
                            style: TextStyle(
                              fontFamily: 'Almarai',
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: const Color(0xFF42BEFE),
                            ),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 15.h),

                    /// زر تسجيل الدخول
                    SizedBox(
                      width: 753.w,
                      height: 73.h,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF42BEFE),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                        ),
                        child: Text(
                          'تسجيل الدخول',
                          style: TextStyle(
                            fontFamily: 'Almarai',
                            fontWeight: FontWeight.bold,
                            fontSize: 40.sp,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: 15.h),

                    /// ليس لديك حساب؟
                    SizedBox(
                      width: 753.w,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'ليس لديك حساب؟ ',
                                  style: TextStyle(
                                    fontFamily: 'Almarai',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.sp,
                                    color: const Color(0xFF9E9E9E),
                                  ),
                                ),
                                TextSpan(
                                  text: 'أنشئ حساب',
                                  style: TextStyle(
                                    fontFamily: 'Almarai',
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15.sp,
                                    color: const Color(0xFF42BEFE),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
