import 'package:app_ventas/src/presentation/auth/login/login_page.dart';
import 'package:app_ventas/src/presentation/auth/register/register_page.dart';
import 'package:app_ventas/src/presentation/pages/principal_page.dart';
import 'package:app_ventas/src/presentation/responsive/aspect_ratio_page.dart';
import 'package:app_ventas/src/presentation/responsive/expanded_flexible_page.dart';
import 'package:app_ventas/src/presentation/responsive/fractionally_sized_box_page.dart';
import 'package:app_ventas/src/presentation/responsive/layout_builder_page.dart';
import 'package:app_ventas/src/presentation/responsive/media_query_page.dart';
import 'package:app_ventas/src/presentation/responsive/orientation_builder_page.dart';
import 'package:app_ventas/src/presentation/responsive/responsive_interface_page.dart';
import 'package:app_ventas/src/presentation/responsive/pro_responsive_page.dart';
import 'package:flutter/material.dart';
import 'package:responsive_framework/responsive_framework.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Responsive PRO',
      theme: _buildProTheme(),
      builder: (context, child) => ResponsiveBreakpoints.builder(
        child: child!,
        breakpoints: [
          const Breakpoint(start: 0, end: 450, name: MOBILE),
          const Breakpoint(start: 451, end: 800, name: TABLET),
          const Breakpoint(start: 801, end: 1920, name: DESKTOP),
          const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        ],
      ),
      initialRoute: 'login',
      routes: {
        'login': (BuildContext context) => LoginPage(),
        'register': (BuildContext context) => RegisterPage(),
        'menu': (BuildContext context) => PrincipalPage(),

        'mediaQuery': (BuildContext context) => MediaQueryPage(),
        'layoutBuilder': (BuildContext context) => LayoutBuilderPage(),
        'orientation': (BuildContext context) => OrientationBuilderPage(),
        'expanded': (BuildContext context) => ExpandedFlexiblePage(),
        'fractionally': (BuildContext context) =>
            const FractionallySizedBoxPage(),
        'aspect': (BuildContext context) => AspectRatioPage(),
        'responsive-interface': (BuildContext context) =>
            ResponsiveInterfacePage(),
        'pro-responsive': (BuildContext context) => ProResponsivePage(),
      },
    );
  }

  ThemeData _buildProTheme() {
    const primaryColor = Color(0xFF2D3748);
    const secondaryColor = Color(0xFF4299E1);
    const surfaceColor = Color(0xFFF7FAFC);
    const backgroundColor = Color(0xFFEDF2F7);

    return ThemeData(
      primarySwatch: Colors.blue,
      primaryColor: primaryColor,
      colorScheme: const ColorScheme.light(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: surfaceColor,
        background: backgroundColor,
        onPrimary: Colors.white,
        onSecondary: Colors.white,
        onSurface: primaryColor,
        onBackground: primaryColor,
      ),
      useMaterial3: true,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryColor,
          foregroundColor: Colors.white,
          elevation: 8,
          shadowColor: secondaryColor.withOpacity(0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryColor,
          side: const BorderSide(color: primaryColor, width: 2),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
      cardTheme: CardThemeData(
        color: surfaceColor,
        elevation: 8,
        shadowColor: Colors.black12,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        margin: const EdgeInsets.all(8),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceColor,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: secondaryColor, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    );
  }
}
