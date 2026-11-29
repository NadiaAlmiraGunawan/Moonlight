import 'package:afterhours/providers/auth.providers.dart';
import 'package:afterhours/providers/product.providers.dart';
import 'providers/cart.providers.dart'; 
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/login.page.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // DUA PROVIDER INI WAJIB TERDAFTAR DI SINI
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()), 
        ChangeNotifierProvider(create: (_) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Afterhours App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.brown,
          scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        ),
        home: const LoginPage(),
      ),
    );
  }
}