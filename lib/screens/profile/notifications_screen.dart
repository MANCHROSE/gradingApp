import 'package:flutter/material.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/models/user_profile.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:provider/provider.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final settings = state.notifications;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Notifications'),
      ),
      body: ListView(
        children: [
          _section(
            context,
            'Common',
            [
              _ToggleRow(
                title: 'General Notification',
                value: settings.generalNotification,
                onChanged: (v) => _update(context, settings.copyWith(generalNotification: v)),
              ),
              _ToggleRow(
                title: 'Sound',
                value: settings.sound,
                onChanged: (v) => _update(context, settings.copyWith(sound: v)),
              ),
              _ToggleRow(
                title: 'Vibrate',
                value: settings.vibrate,
                onChanged: (v) => _update(context, settings.copyWith(vibrate: v)),
              ),
            ],
          ),
          _section(
            context,
            'Others',
            [
              _ToggleRow(
                title: 'New Service Available',
                value: settings.newServiceAvailable,
                onChanged: (v) =>
                    _update(context, settings.copyWith(newServiceAvailable: v)),
              ),
              _ToggleRow(
                title: 'New Tips Available',
                value: settings.newTipsAvailable,
                onChanged: (v) =>
                    _update(context, settings.copyWith(newTipsAvailable: v)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _update(BuildContext context, NotificationSettings settings) {
    context.read<AppState>().updateNotification(settings);
  }

  Widget _section(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
          child: Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: AppColors.navy,
            ),
          ),
        ),
        ...children,
      ],
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(
        title,
        style: const TextStyle(color: AppColors.navy),
      ),
      value: value,
      activeThumbColor: AppColors.primary,
      onChanged: onChanged,
    );
  }
}

extension on NotificationSettings {
  NotificationSettings copyWith({
    bool? generalNotification,
    bool? sound,
    bool? vibrate,
    bool? newServiceAvailable,
    bool? newTipsAvailable,
  }) {
    return NotificationSettings(
      generalNotification: generalNotification ?? this.generalNotification,
      sound: sound ?? this.sound,
      vibrate: vibrate ?? this.vibrate,
      newServiceAvailable: newServiceAvailable ?? this.newServiceAvailable,
      newTipsAvailable: newTipsAvailable ?? this.newTipsAvailable,
    );
  }
}
