import 'package:flutter/material.dart';

class AppColors {
  // Orange
  static const Color orange50 = Color(0xffFFF1E6);
  static const Color orange100 = Color(0xffffe4b0);
  static const Color orange200 = Color(0xfff9b98a);
  static const Color orange300 = Color(0xfff15454);
  static const Color orange400 = Color(0xfff1833f);
  static const Color orange500 = Color(0xffff7300);
  static const Color orange600 = Color(0xffe86900);
  static const Color orange700 = Color(0xffB55200);

  // Grey
  static const Color grey50 = Color(0xffe8e8e9);
  static const Color grey100 = Color(0xffbbbbbb);
  static const Color grey200 = Color(0xff9a9a9a);
  static const Color grey300 = Color(0xff6b6c6c);
  static const Color grey400 = Color(0xff505050);
  static const Color grey500 = Color(0xff242424);

  // White
  static const Color white50 = Color(0xfffefefe);
  static const Color white100 = Color(0xfffcfcfc);
  static const Color white200 = Color(0xfffbfbfb);
  static const Color white300 = Color(0xfff9f9f9);
  static const Color white400 = Color(0xfff8f8f8);
  static const Color white500 = Color(0xfff6f6f6);

  // Black
  static const Color black50 = Color(0xffE9E9E9);
  static const Color black100 = Color(0xffBBBBBB);
  // static const Color black200 = Color(0xfffbfbfb);
  static const Color black300 = Color(0xff6C6C6C);
  static const Color black400 = Color(0xff505050);
  static const Color black500 = Color(0xff242424);

  // Red
  static const Color red50 = Color(0xfffff7f7);
  static const Color red100 = Color(0xffffd5d5);
  static const Color red200 = Color(0xffff9191);
  static const Color red300 = Color(0xfff56e6e);
  static const Color red400 = Color(0xfff33f3f);
  static const Color red500 = Color(0xffff0f0f);
  static const Color red600 = Color(0xffe00e0e);
  static const Color red700 = Color(0xffb00b0b);

  // Purple
  static const Color purple = Color(0xffAF52DE);

  // Indigo
  static const Color indigo = Color(0xff5856D6);

  // Brown
  static const Color brown = Color(0xffA2845E);

  // Green
  static const Color green50 = Color(0xffedf8ec);
  static const Color green100 = Color(0xffc7e8c5);
  static const Color green200 = Color(0xffacd9a9);
  static const Color green300 = Color(0xff86cd81);
  static const Color green400 = Color(0xff6fc469);
  static const Color green500 = Color(0xff4b8543);
  static const Color green600 = Color(0xff4a5d3d);
  static const Color green700 = Color(0xff358130);

  static MaterialColor customOrange = const MaterialColor(
    0xffe86900, // Couleur principale (orange-600)
    <int, Color>{
      50: Color(0xfffff6e6), // orange-50
      100: Color(0xffffd4a0), // orange-100
      200: Color(0xffffb98a), // orange-200
      300: Color(0xfff15400), // orange-300
      400: Color(0xffff8333), // orange-400
      500: Color(0xffff7300), // orange-500
      600: Color(0xffe86900), // orange-600 (principale)
      700: Color(0xffb55200), // orange-700
    },
  );
}
