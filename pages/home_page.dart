import 'package:flutter/material.dart';
import '../molecules/info_card.dart';
import '../molecules/action_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actividad Moviles'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const InfoCard(
              title: "Nombre",
              description: "Angel Gabriel Garcia Samayoa",
              cardColor: Colors.blue,
            ),

            const InfoCard(
              title: "Celular",
              description: "81 - 4438 - 4806"
                  "36",
              cardColor: Colors.green,
            ),

            const SizedBox(height: 20),

            ActionButton(
              label: "Botón Me gusta",
              icon: Icons.star,
              buttonColor: Colors.orange,
              onPressed: () => _showMessage(context, "¡Botón molécula funcionando!"),
            ),

            const SizedBox(height: 10),

            ActionButton(
              label: "Botón Like",
              icon: Icons.thumb_up,
              buttonColor: Colors.purple,
              onPressed: () => _showMessage(context, "¡Segunda molécula funciona!"),
            ),
          ],
        ),
      ),
    );
  }
}