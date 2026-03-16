import 'package:flutter/material.dart';

class AcordesScreen extends StatelessWidget {
  const AcordesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.arrow_back, color: Colors.black),
                  const SizedBox(width: 8),
                  Text(
                    'NIVEL: BÁSICO',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.music_note, color: Colors.redAccent),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                'Elige tus Acordes',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                '¡Toca una burbuja para aprender!',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 24),
              // Progreso de dominio
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Progreso de Dominio',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text('3 / 8 Acordes', style: TextStyle(color: Colors.green)),
                ],
              ),
              const SizedBox(height: 8),
              LinearProgressIndicator(
                value: 0.375,
                color: Colors.green,
                backgroundColor: Colors.green.shade100,
                minHeight: 8,
                borderRadius: BorderRadius.circular(8),
              ),
              const SizedBox(height: 24),
              // Burbuja de acorde
              Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.green,
                            child: Text(
                              'C',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Do Mayor',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              Text(
                                'LA BASE',
                                style: TextStyle(color: Colors.green),
                              ),
                            ],
                          ),
                          Spacer(),
                          Icon(Icons.volume_up, color: Colors.grey),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Diagrama del acorde
                      Container(
                        height: 120,
                        width: double.infinity,
                        color: Colors.grey.shade100,
                        child: Center(
                          child: Text(
                            'Diagrama aquí',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Burbuja de otros acordes
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _AcordeBubble('G', 'Sol Mayor', 'BRILLANTE', Colors.blue),
                  _AcordeBubble('D', 'Re Mayor', 'TRIANGULAR', Colors.purple),
                  _AcordeBubble('Am', 'La Menor', 'MELANCÓLICO', Colors.orange),
                  _AcordeBubble(
                    'Em',
                    'Mi Menor',
                    'Oscuro',
                    Colors.grey,
                    locked: true,
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                      horizontal: 32,
                    ),
                  ),
                  child: const Text(
                    'INICIAR PRÁCTICA',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AcordeBubble extends StatelessWidget {
  final String letra;
  final String nombre;
  final String descripcion;
  final Color color;
  final bool locked;

  const _AcordeBubble(
    this.letra,
    this.nombre,
    this.descripcion,
    this.color, {
    this.locked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: locked ? Colors.grey.shade300 : color,
          child: Text(
            letra,
            style: TextStyle(
              color: locked ? Colors.grey : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(nombre, style: TextStyle(fontWeight: FontWeight.bold)),
        Text(descripcion, style: TextStyle(color: color)),
        if (locked) Icon(Icons.lock, color: Colors.grey),
      ],
    );
  }
}
