import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import '../services/profile_service.dart';
import '../widgets/role_guard.dart';
import 'login_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final Future<UserProfile?> _profileFuture;

  @override
  void initState() {
    super.initState();
    _profileFuture = ProfileService().getMyProfile();
  }

  Future<void> _logout() async {
    await AuthService.instance.logout();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KosFinder'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: _logout,
          ),
        ],
      ),
      body: FutureBuilder<UserProfile?>(
        future: _profileFuture,
        builder: (context, snap) {
          if (snap.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text('Error: ${snap.error}'),
              ),
            );
          }
          if (snap.data == null) {
            return const Center(
              child: Text('Data profil tidak ditemukan di tabel profiles'),
            );
          }
          final p = snap.data!;
          return ListView(
            children: [
              ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Nama'),
                subtitle: Text(p.name.isEmpty ? '-' : p.name),
              ),
              ListTile(
                leading: const Icon(Icons.email),
                title: const Text('Email'),
                subtitle: Text(p.email),
              ),
              ListTile(
                leading: const Icon(Icons.badge),
                title: const Text('Role'),
                subtitle: Text(p.role),
              ),
              const Divider(height: 32),

              // Semua user yang login bisa melihat daftar kos
              ListTile(
                leading: const Icon(Icons.search),
                title: const Text('Cari Kos'),
                subtitle: const Text('Lihat daftar kos yang tersedia'),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Fitur Cari Kos')),
                  );
                },
              ),

              // Hanya owner & admin yang bisa melihat menu Kelola Kos
              RoleGuard(
                role: p.role,
                allowedRoles: const ['owner', 'admin'],
                child: ListTile(
                  leading: const Icon(Icons.home_work),
                  title: const Text('Kelola Kos'),
                  subtitle: const Text('Tambah atau edit data kos Anda'),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Fitur Kelola Kos (Owner/Admin)'),
                      ),
                    );
                  },
                ),
              ),

              // Hanya admin yang bisa melihat Panel Admin
              RoleGuard(
                role: p.role,
                allowedRoles: const ['admin'],
                child: ListTile(
                  leading: const Icon(Icons.admin_panel_settings),
                  title: const Text('Panel Admin'),
                  subtitle: const Text('Kelola semua pengguna dan data kos'),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Fitur Panel Admin')),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}