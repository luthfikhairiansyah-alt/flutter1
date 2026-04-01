import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../profile/profile_selection_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final activeProfile = context.watch<AppState>().activeProfile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan & Profil', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (activeProfile != null) ...[
              Row(
                children: [
                  CircleAvatar(
                    backgroundImage: NetworkImage(activeProfile.avatarUrl),
                    radius: 30,
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(activeProfile.name, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const Text('Anggota Premium', style: TextStyle(color: Colors.amber)),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () {},
                  )
                ],
              ),
              const SizedBox(height: 32),
            ],
            
            const Text('Akun', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ListTile(
               leading: const Icon(Icons.subscriptions),
               title: const Text('Langganan'),
               trailing: const Icon(Icons.chevron_right),
               onTap: (){},
            ),
            ListTile(
               leading: const Icon(Icons.security),
               title: const Text('Kata Sandi & Keamanan'),
               trailing: const Icon(Icons.chevron_right),
               onTap: (){},
            ),
            const Divider(color: Colors.grey),
            
            const SizedBox(height: 16),
            const Text('Aplikasi', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
            ListTile(
               leading: const Icon(Icons.download),
               title: const Text('Preferensi Unduhan'),
               subtitle: const Text('Wi-Fi Saja'),
               trailing: const Icon(Icons.chevron_right),
               onTap: (){},
            ),
            ListTile(
               leading: const Icon(Icons.language),
               title: const Text('Bahasa'),
               subtitle: const Text('Indonesia'),
               trailing: const Icon(Icons.chevron_right),
               onTap: (){},
            ),
            const Divider(color: Colors.grey),

            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const ProfileSelectionScreen()),
                  );
                },
                child: const Text('Ganti Profil'),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                onPressed: () {
                  // Simulate logout
                  Navigator.popUntil(context, (route) => route.isFirst);
                },
                child: const Text('Keluar (Log Out)'),
              ),
            ),
            const SizedBox(height: 40),
            const Center(child: Text('Aflix Versi 1.0.0', style: TextStyle(color: Colors.grey, fontSize: 12))),
          ],
        ),
      ),
    );
  }
}
