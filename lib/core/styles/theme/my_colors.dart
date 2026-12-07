import 'package:flutter/material.dart';

class MyColors extends ThemeExtension<MyColors> {
  const MyColors({
    required this.mainColor,
    required this.primaryLight,
    required this.primaryDark,
    required this.textColor,
    required this.backGColor,
    required this.navBarColor,
    required this.borderColor,
    required this.drawerSelected,
    required this.drawerHover,
    required this.surface,
    required this.inputBackground,
    required this.accentYellow,
  });

  final Color mainColor;
  final Color primaryLight;
  final Color primaryDark;
  final Color textColor;
  final Color? backGColor;
  final Color? navBarColor;
  final Color? borderColor;
  final Color drawerSelected;
  final Color drawerHover;
  final Color surface;
  final Color inputBackground;
  final Color accentYellow;

  @override
  MyColors copyWith({
    Color? mainColor,
    Color? primaryLight,
    Color? primaryDark,
    Color? textColor,
    Color? backGColor,
    Color? navBarColor,
    Color? borderColor,
    Color? drawerSelected,
    Color? drawerHover,
    Color? surface,
    Color? inputBackground,
    Color? accentYellow,
  }) {
    return MyColors(
      mainColor: mainColor ?? this.mainColor,
      primaryLight: primaryLight ?? this.primaryLight,
      primaryDark: primaryDark ?? this.primaryDark,
      textColor: textColor ?? this.textColor,
      backGColor: backGColor ?? this.backGColor,
      navBarColor: navBarColor ?? this.navBarColor,
      borderColor: borderColor ?? this.borderColor,
      drawerSelected: drawerSelected ?? this.drawerSelected,
      drawerHover: drawerHover ?? this.drawerHover,
      surface: surface ?? this.surface,
      inputBackground: inputBackground ?? this.inputBackground,
      accentYellow: accentYellow ?? this.accentYellow,
    );
  }

  @override
  MyColors lerp(covariant ThemeExtension<MyColors>? other, double t) {
    if (other is! MyColors) return this;
    return MyColors(
      mainColor: Color.lerp(mainColor, other.mainColor, t)!,
      primaryLight: Color.lerp(primaryLight, other.primaryLight, t)!,
      primaryDark: Color.lerp(primaryDark, other.primaryDark, t)!,
      textColor: Color.lerp(textColor, other.textColor, t)!,
      navBarColor: Color.lerp(navBarColor, other.navBarColor, t),
      backGColor: Color.lerp(backGColor, other.backGColor, t),
      borderColor: Color.lerp(borderColor, other.borderColor, t),
      drawerSelected: Color.lerp(drawerSelected, other.drawerSelected, t)!,
      drawerHover: Color.lerp(drawerHover, other.drawerHover, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      inputBackground: Color.lerp(inputBackground, other.inputBackground, t)!,
      accentYellow: Color.lerp(accentYellow, other.accentYellow, t)!,
    );
  }

  static const MyColors dark = MyColors(
    mainColor: Color(0xFF12261F),
    primaryLight: Color(0xFF22C55E), 
    primaryDark: Color(0xFF16A344),  
    navBarColor: Color(0xFF12261F),
    textColor: Color(0xFFFFFFFF),
    borderColor: Color(0xFF1D3B31),
    backGColor: Color(0xFF0E1B17),
    drawerSelected: Color(0xFFFFD54D),
    drawerHover: Color(0x1AFFD54D),
    surface: Color(0xFF12261F),
    inputBackground: Color(0xFF1D3B31),
    accentYellow: Color(0xFFFFD54D),
  );

  static const MyColors light = MyColors(
    mainColor: Color(0xFFFFFFFF),
    primaryLight: Color(0xFF22C55E), 
    primaryDark: Color(0xFF16A344),  
    navBarColor: Color(0xFFFFFFFF),
    textColor: Color(0xFF1F2937),
    borderColor: Color(0xFFE5E7EB),
    backGColor: Color(0xFFF4f2ee),
    drawerSelected: Color(0xFF16A344),
    drawerHover: Color(0x1AFFD54D),
    surface: Color(0xFFFFFFFF),
    inputBackground: Color(0xFFF9FAFB),
    accentYellow: Color(0xFFFFD54D),
  );
}
