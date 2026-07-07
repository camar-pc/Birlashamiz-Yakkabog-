import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/atoms/ag_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: AppColors.lightPrimary,
              child: Icon(Icons.person, size: 50, color: Colors.white),
            ),
            const SizedBox(height: 16),
            const Text(
              'Mehmon foydalanuvchi',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Tizimga kirmagansiz',
              style: TextStyle(color: isDark ? Colors.white54 : Colors.black54),
            ),
            const SizedBox(height: 32),
            _buildListTile(context, Icons.inventory_2_outlined, 'Mening e\'lonlarim'),
            _buildListTile(context, Icons.settings_outlined, 'Sozlamalar'),
            _buildListTile(context, Icons.help_outline, 'Yordam'),
            const SizedBox(height: 32),
            AgButton(
              label: 'Tizimga kirish',
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(BuildContext context, IconData icon, String title) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}
