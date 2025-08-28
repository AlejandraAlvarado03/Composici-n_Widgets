import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final bool isDarkMode;
  final bool remindersEnabled;
  final ValueChanged<bool> onThemeChanged;
  final ValueChanged<bool> onRemindersChanged;

  const SettingsScreen({
    Key? key,
    required this.isDarkMode,
    required this.remindersEnabled,
    required this.onThemeChanged,
    required this.onRemindersChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        SwitchListTile(
          title: const Text("Tema oscuro"),
          subtitle: const Text("Activa o desactiva el modo oscuro"),
          value: isDarkMode,
          onChanged: onThemeChanged,
          secondary: const Icon(Icons.dark_mode),
        ),
        const Divider(),
        SwitchListTile(
          title: const Text("Recordatorios de entrenamiento"),
          subtitle: const Text("Recibe notificaciones para no perder tu rutina"),
          value: remindersEnabled,
          onChanged: onRemindersChanged,
          secondary: const Icon(Icons.alarm),
        ),
      ],
    );
  }
}
