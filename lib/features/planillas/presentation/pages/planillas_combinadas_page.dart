import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';

class PlanillasCombinadasPage extends StatelessWidget {
  const PlanillasCombinadasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Planillas Combinadas',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text('Gestiona tus presupuestos completos por proyecto'),
          const SizedBox(height: 32),
          const Center(
            child: Column(
              children: [
                Icon(
                  Icons.layers_outlined,
                  size: 64,
                  color: AppColors.primary,
                ),
                SizedBox(height: 8),
                Text('No hay planillas combinadas'),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            icon: const Icon(Icons.add_circle_outline),
            label: const Text('Combinar planillas de plomería y electricidad'),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Función de combinadas disponible próximamente'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

