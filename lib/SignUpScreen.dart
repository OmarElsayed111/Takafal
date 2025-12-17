import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:takafal/CustomAppBar.dart';
import 'package:takafal/CustomTextField.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _agreeTerms = false;

  @override
  Widget build(BuildContext context) {
    double horizontalPadding = 20.w; // نفس contentPadding في TextField

    return Scaffold(
      backgroundColor: const Color(0xFFD0D0D1),
      appBar: CustomAppBar(
        onLogin: () {},
        onRegister: () {},
        onCases: () {},
        onAbout: () {},
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: Center(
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
                    SizedBox(height: 35.h),

                    /// العنوان
                    Text(
                      'أنشئ حسابك',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Almarai',
                        fontWeight: FontWeight.bold,
                        fontSize: 60.sp,
                        color: const Color(0xFF099AD9),
                      ),
                    ),
                    SizedBox(height: 35.h),

                    /// الاسم بالكامل
                    CustomTextField(hintText: 'الاسم بالكامل'),
                    SizedBox(height: 25.h),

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
                    SizedBox(height: 7.h),

                    /// نص شروط كلمة السر (محاذي بداية الكتابة)
                    Padding(
                      padding: EdgeInsets.only(
                        left: horizontalPadding,
                        right: horizontalPadding,
                      ),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          'يجب أن تحتوي على 8 أحرف، رقم، ورمز خاص',
                          style: TextStyle(
                            fontFamily: 'Almarai',
                            fontWeight: FontWeight.w400,
                            fontSize: 15.sp,
                            color: const Color(0xFF9E9E9E),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15.h),

                    /// تأكيد كلمة السر
                    CustomTextField(
                      hintText: 'تأكيد كلمة السر',
                      obscureText: _obscureConfirmPassword,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureConfirmPassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                        onPressed: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                      ),
                    ),
                    SizedBox(height: 15.h),

                    /// موافقة على الشروط والأحكام (محاذاة مع TextField)
                    Padding(
                      padding: EdgeInsets.only(
                        left: horizontalPadding,
                        right: horizontalPadding,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Checkbox(
                            value: _agreeTerms,
                            onChanged: (value) {
                              setState(() {
                                _agreeTerms = value ?? false;
                              });
                            },
                            activeColor: const Color(0xFF42BEFE),
                          ),
                          Flexible(
                            child: Text.rich(
                              TextSpan(
                                text: 'أوافق على ',
                                style: TextStyle(
                                  fontFamily: 'Almarai',
                                  fontWeight: FontWeight.w400,
                                  fontSize: 15.sp,
                                  color: const Color(0xFF9E9E9E),
                                ),
                                children: [
                                  TextSpan(
                                    text: 'الشروط والأحكام',
                                    style: TextStyle(
                                      color: const Color(0xFF42BEFE),
                                    ),
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 17.h),

                    /// زر إنشاء حساب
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
                          'إنشاء حساب',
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

                    /// لديك حساب بالفعل؟ تسجيل الدخول (محاذاة مع TextField)
                    Padding(
                      padding: EdgeInsets.only(
                        left: horizontalPadding,
                        right: horizontalPadding,
                      ),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: RichText(
                          text: TextSpan(
                            style: TextStyle(
                              fontFamily: 'Almarai',
                              fontWeight: FontWeight.w400,
                              fontSize: 15.sp,
                              color: const Color(0xFF9E9E9E),
                            ),
                            children: [
                              const TextSpan(text: 'لديك حساب بالفعل؟ '),
                              TextSpan(
                                text: 'تسجيل الدخول',
                                style: TextStyle(
                                  color: const Color(0xFF42BEFE),
                                ),
                              ),
                            ],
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
