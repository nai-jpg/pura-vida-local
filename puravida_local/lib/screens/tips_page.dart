import 'package:flutter/material.dart';

class TipsPage extends StatelessWidget {
  const TipsPage({super.key});

  final List<Map<String, dynamic>> tips = const [
    {
      'title': 'Transporte',
      'content': 'Usa los buses locales para moverte entre pueblos. Son económicos y te permiten conocer gente local. Para distancias cortas, alquilar bicicleta es una excelente opción.',
      'icon': Icons.directions_bus,
    },
    {
      'title': 'Presupuesto',
      'content': 'Come en "sodas" (restaurantes locales) para ahorrar dinero. Una comida típica cuesta entre \$5-8. Los hostales van desde \$10-25 por noche. Evita restaurantes turísticos.',
      'icon': Icons.attach_money,
    },
    {
      'title': 'Seguridad',
      'content': 'Costa Rica es seguro, pero toma precauciones. No dejes pertenencias en la playa, usa casilleros en hostales, y evita caminar solo de noche. Lleva poco efectivo.',
      'icon': Icons.security,
    },
    {
      'title': 'Mejor temporada',
      'content': 'La temporada seca (marzo-abril y septiembre-octubre) es ideal. Evita noviembre-enero si puedes por las lluvias intensas. La costa caribeña tiene su propio microclima.',
      'icon': Icons.wb_sunny,
    },
    {
      'title': 'Qué llevar',
      'content': 'Repelente biodegradable, bloqueador solar reef-safe, ropa ligera, impermeable, zapatos para agua, y una mochila resistente. ¡No olvides tu cámara!',
      'icon': Icons.luggage,
    },
    {
      'title': 'Consejos extra',
      'content': 'Aprende frases básicas en español. Respeta la vida silvestre (no alimentar animales). Compra en mercados locales. Y recuerda: "Pura Vida" no es solo un saludo, es un estilo de vida.',
      'icon': Icons.lightbulb,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Consejos Mochileros'),
        centerTitle: true,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.green.shade50,
              Colors.white,
            ],
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: tips.length,
          itemBuilder: (context, index) {
            final tip = tips[index];
            return _buildTipCard(
              tip['title'] as String,
              tip['content'] as String,
              tip['icon'] as IconData,
            );
          },
        ),
      ),
    );
  }

  Widget _buildTipCard(String title, String content, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2E7D32).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: const Color(0xFFF9A825),
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2E7D32),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              content,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 12),
            Divider(color: Colors.grey.shade300),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.check_circle_outline,
                  size: 18,
                  color: Colors.green.shade600,
                ),
                const SizedBox(width: 4),
                Text(
                  'Consejo verificado',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
