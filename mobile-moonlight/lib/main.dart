import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Sesuaikan path import dengan struktur folder milikmu
import 'pages/splashscreen.page.dart';
import 'providers/category.providers.dart';
import 'providers/auth.providers.dart';
import 'providers/product.providers.dart';
import 'providers/cart.providers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => CategoryProvider()),
      ],
      child: MaterialApp(
        title: 'Moonlight Coffee Shop',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          brightness: Brightness.dark,
          scaffoldBackgroundColor: const Color(0xFF121212),
          primaryColor: const Color(0xFFF5E6D3),
          colorScheme: const ColorScheme.dark(
            primary: Color(0xFFF5E6D3),
            secondary: Color(0xFFD4B895),
            surface: Color(0xFF3E2723),     
          ),
          fontFamily: 'Poppins',
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF121212),
            elevation: 0,
            centerTitle: true,
            iconTheme: IconThemeData(color: Color(0xFFF5E6D3)),
            titleTextStyle: TextStyle(
              color: Color(0xFFF5E6D3),
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: const Color(0xFF3E2723),
            labelStyle: const TextStyle(color: Colors.grey),
            hintStyle: const TextStyle(color: Colors.grey),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFF5E6D3)),
            ),
          ),
          // PERBAIKAN: Menggunakan DialogThemeData
          dialogTheme: const DialogThemeData(
            backgroundColor: Color(0xFF3E2723),
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF5E6D3),
              foregroundColor: const Color(0xFF121212),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        home: const SplashPage(),
      ),
    );
  }
}