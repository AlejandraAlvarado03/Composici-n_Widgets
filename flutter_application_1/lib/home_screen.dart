import 'package:flutter/material.dart';
import 'widgets/custom_card.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        // Imagen motivacional
        ClipRRect(
          borderRadius: BorderRadius.circular(15),
          child: Image.network(
            "https://images.unsplash.com/photo-1558611848-73f7eb4001a1?ixlib=rb-4.0.3&auto=format&fit=crop&w=1200&q=80",
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 20),

        const Text(
          "¡Bienvenido a tu App Fitness!",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        const Text(
          "Alcanza tus metas con rutinas, planes de nutrición "
          "y seguimiento de tu progreso.",
          style: TextStyle(fontSize: 16, color: Color.fromARGB(135, 146, 131, 131)),
        ),
        const SizedBox(height: 20),

        const CustomCard(
          title: "Rutinas de Ejercicio",
          description: "Explora rutinas diseñadas para fuerza, cardio y flexibilidad.",
          icon: Icons.fitness_center,
          color: Colors.deepOrange,
        ),
        const SizedBox(height: 10),
        const CustomCard(
          title: "Plan de Nutrición",
          description: "Encuentra dietas y consejos alimenticios para mejorar tu rendimiento.",
          icon: Icons.local_dining,
          color: Colors.green,
        ),
        const SizedBox(height: 10),
        const CustomCard(
          title: "Mi Progreso",
          description: "Lleva el control de tus entrenamientos y logros.",
          icon: Icons.show_chart,
          color: Colors.blueAccent,
        ),
      ],
    );
  }
}
