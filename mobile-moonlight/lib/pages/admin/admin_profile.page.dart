import 'package:afterhours/pages/login.page.dart';
import 'package:afterhours/providers/auth.providers.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


class AdminProfilePage extends StatelessWidget {
  const AdminProfilePage({super.key});

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF3E2723),
          title: const Text('Konfirmasi Logout', style: TextStyle(color: Colors.white)),
          content: const Text('Apakah Anda yakin ingin keluar dari aplikasi?', style: TextStyle(color: Colors.grey)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(),
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.of(ctx).pop();
                await authProvider.logout();
                if (context.mounted) {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                    (route) => false,
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text('Logout', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const CircleAvatar(
                radius: 50,
                backgroundColor: Color(0xFF3E2723),
                child: Icon(Icons.person, size: 60, color: Color(0xFFF5E6D3)),
              ),
              const SizedBox(height: 16),
              Text(
                authProvider.user?.name ?? 'Admin Moonlight',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 4),
              Text(
                authProvider.user?.email ?? 'admin@moonlight.com',
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 8),
              Chip(
                label: Text(authProvider.user?.role.toUpperCase() ?? 'ADMIN'),
                backgroundColor: const Color(0xFF3E2723),
                labelStyle: const TextStyle(color: Color(0xFFF5E6D3)),
              ),
              const SizedBox(height: 32),
              
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.grey),
                title: const Text('Pengaturan Aplikasi', style: TextStyle(color: Colors.white)),
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                onTap: () {},
              ),
              ListTile(
                leading: const Icon(Icons.info_outline, color: Colors.grey),
                title: const Text('Tentang Moonlight', style: TextStyle(color: Colors.white)),
                trailing: const Icon(Icons.chevron_right, color: Colors.grey),
                onTap: () {},
              ),
              
              const SizedBox(height: 24),
              const Divider(color: Color(0xFF2C2C2C)),
              const SizedBox(height: 8),
              
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text('Logout', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                onTap: () => _showLogoutDialog(context, authProvider),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}