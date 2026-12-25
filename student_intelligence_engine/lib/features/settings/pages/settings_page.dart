import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/ui_components.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SectionHeader(title: 'Settings'),
              const SizedBox(height: 32),
              _buildSettingsGroup('Account', [
                _buildSettingRow(LucideIcons.mail, 'Email Address', 'alex@example.com'),
                _buildSettingRow(LucideIcons.lock, 'Password', '********'),
              ]),
              _buildSettingsGroup('Preferences', [
                _buildSettingRow(LucideIcons.bell, 'Notifications', 'Enabled'),
                _buildSettingRow(LucideIcons.moon, 'Appearance', 'System Default'),
              ]),
              _buildSettingsGroup('About', [
                _buildSettingRow(LucideIcons.info, 'Version', '1.0.0'),
                _buildSettingRow(LucideIcons.fileText, 'Terms of Service', ''),
              ]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingsGroup(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 1)),
        const SizedBox(height: 16),
        Container(
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.border, width: 0.5),
            ),
          ),
          child: Column(
            children: children,
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _buildSettingRow(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 16),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 16))),
          if (value.isNotEmpty)
            Text(value, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(width: 8),
          const Icon(LucideIcons.chevronRight, size: 16, color: AppColors.textSecondary),
        ],
      ),
    );
  }
}
