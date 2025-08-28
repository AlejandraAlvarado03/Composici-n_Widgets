import 'package:flutter/material.dart';
import 'widgets/custom_card.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: const [
        CustomCard(
          title: "Mi Perfil",
          description: "Actualizar información.",
          icon: Icons.person,
          color: Colors.purple,
        ),
        SizedBox(height: 10),
        CustomCard(
          title: "Estadísticas",
          description: "Detalles de tu actividad y logros alcanzados.",
          icon: Icons.bar_chart,
          color: Colors.orange,
        ),
      ],
    );
  }
}
