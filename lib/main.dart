import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'web_app.dart'; // must contain/export WebHomePage
import 'state/cart_store.dart';
import 'state/wishlist_store.dart';
import 'state/address_store.dart';
import 'state/order_store.dart'; // 👈 NEW
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const WebAppRoot());
}

class WebAppRoot extends StatelessWidget {
  const WebAppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartStore()),
        ChangeNotifierProvider(create: (_) => WishlistStore()),
        ChangeNotifierProvider(create: (_) => AddressStore()), 
        ChangeNotifierProvider(create: (_) => OrderStore()), // 👈 NEW

      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: luxeLightJewelryTheme(),
        home: const WebHomePage(),
      ),
    );
  }
}

// -------------------- THEMES --------------------

ThemeData luxeJewelryTheme() {
  const seed = Color(0xFFD7B56D); // soft gold
  const surface = Color(0xFF0D0B12); // deep plum-black
  const onSurface = Color(0xFFF6F1FF);

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    ).copyWith(
      surface: surface,
      onSurface: onSurface,
      primary: const Color(0xFFD7B56D),
      secondary: const Color(0xFFE59DB6), // rose
      tertiary: const Color(0xFFB8C7FF), // soft lavender
      surfaceContainerHighest: const Color(0xFF161322),
      outlineVariant: const Color(0xFF2D2942),
    ),
    scaffoldBackgroundColor: surface,
  );

  return base.copyWith(
    textTheme: base.textTheme.apply(
      bodyColor: onSurface,
      displayColor: onSurface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      foregroundColor: onSurface,
      elevation: 0,
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF161322),
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF121022),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w800),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      side: const BorderSide(color: Color(0x332D2942)),
    ),
  );
}

ThemeData luxeLightJewelryTheme() {
  const seed = Color(0xFFD7B56D); // gold
  const surface = Color(0xFFFFFBF5); // ivory
  const surfaceHi = Color(0xFFF6F0E7); // warm card surface
  const onSurface = Color(0xFF1B1A1F); // near-black text
  const outline = Color(0xFFE4D8C7); // warm outline

  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.light,
    ).copyWith(
      surface: surface,
      onSurface: onSurface,
      primary: const Color(0xFFC9A24D),
      onPrimary: Colors.white,
      secondary: const Color(0xFFE7A7B6),
      tertiary: const Color(0xFF7B6CF6),
      surfaceContainerHighest: surfaceHi,
      outlineVariant: outline,
    ),
    scaffoldBackgroundColor: surface,
  );

  return base.copyWith(
    appBarTheme: const AppBarTheme(
      backgroundColor: surface,
      foregroundColor: onSurface,
      elevation: 0,
    ),
    textTheme: base.textTheme.copyWith(
      headlineMedium: base.textTheme.headlineMedium?.copyWith(letterSpacing: -0.4),
      titleLarge: base.textTheme.titleLarge?.copyWith(letterSpacing: -0.2),
    ),
    dividerTheme: const DividerThemeData(color: outline, thickness: 1),
    cardTheme: CardThemeData(
      color: surfaceHi,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: outline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: outline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFC9A24D), width: 1.5),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFFC9A24D),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        textStyle: const TextStyle(fontWeight: FontWeight.w800),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: const Color(0xFF1B1A1F),
        side: const BorderSide(color: outline),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: const Color(0xFF3A2F1C),
        textStyle: const TextStyle(fontWeight: FontWeight.w700),
      ),
    ),
    chipTheme: base.chipTheme.copyWith(
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFFFFF1D6),
      side: const BorderSide(color: outline),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      labelStyle: const TextStyle(fontWeight: FontWeight.w700, color: onSurface),
    ),
    iconTheme: const IconThemeData(color: Color(0xFF2A2520)),
    snackBarTheme: const SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
    ),
  );
}
