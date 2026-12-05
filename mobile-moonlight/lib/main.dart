import 'package:afterhours/pages/splashscreen.page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
            surface: Color(0xFF1E1E1E),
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