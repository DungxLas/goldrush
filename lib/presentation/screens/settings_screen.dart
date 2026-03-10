import 'package:flutter/material.dart';
import 'package:goldrush/presentation/providers/settings_provider.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cài đặt')),
      body: Consumer<SettingsProvider>(
        builder: (context, provider, child) {
          final settings = provider.settings;

          return ListView(
            children: [
              _buildSectionHeader('Giao diện'),
              SwitchListTile(
                title: const Text('Chế độ tối (Dark Mode)'),
                value: settings.isDarkMode,
                onChanged: (val) => provider.updateTheme(val),
              ),
              const Divider(),
              _buildSectionHeader('Thông báo nhắc nhở'),
              ListTile(
                title: const Text('Morning Digest'),
                subtitle: Text('${settings.morningDigestHour.toString().padLeft(2, '0')}:${settings.morningDigestMinute.toString().padLeft(2, '0')}'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay(hour: settings.morningDigestHour, minute: settings.morningDigestMinute),
                  );
                  if (time != null) {
                    provider.updateMorningDigest(time.hour, time.minute);
                  }
                },
              ),
              ListTile(
                title: const Text('Evening Digest'),
                subtitle: Text('${settings.eveningDigestHour.toString().padLeft(2, '0')}:${settings.eveningDigestMinute.toString().padLeft(2, '0')}'),
                trailing: const Icon(Icons.access_time),
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay(hour: settings.eveningDigestHour, minute: settings.eveningDigestMinute),
                  );
                  if (time != null) {
                    provider.updateEveningDigest(time.hour, time.minute);
                  }
                },
              ),
              const Divider(),
              _buildSectionHeader('Hệ thống'),
              ListTile(
                title: const Text('Số thẻ Freeze Card còn lại'),
                trailing: CircleAvatar(
                  backgroundColor: Colors.blue.shade100,
                  radius: 14,
                  child: Text('${settings.freezeCardsRemaining}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                ),
              ),
              const Divider(),
              _buildSectionHeader('Tài khoản'),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.red),
                title: const Text('Đăng xuất', style: TextStyle(color: Colors.red)),
                onTap: () {
                  // TODO: Implement logout
                },
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}
