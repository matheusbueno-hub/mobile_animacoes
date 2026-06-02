import 'package:flutter/material.dart';

class MeditationScreen extends StatelessWidget {
  const MeditationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de sessões fictícias para preencher a tela com estilo
    final sessoes = [
      {"titulo": "Alívio da Ansiedade", "tempo": "10 min", "icone": Icons.air},
      {"titulo": "Sono Profundo e Calmo", "tempo": "20 min", "icone": Icons.dark_mode},
      {"titulo": "Foco e Presença", "tempo": "15 min", "icone": Icons.wb_sunny},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F6), // Corrigido o formato Hexadecimal
      appBar: AppBar(
        title: const Text("Selecione uma Prática", style: TextStyle(fontWeight: FontWeight.w400)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Como você quer se sentir agora?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Color(0xff3a504b)),
            ),
            const SizedBox(height: 20),
            
            // Cria os cards dinamicamente na tela
            Expanded(
              child: ListView.builder(
                itemCount: sessoes.length,
                itemBuilder: (context, index) {
                  final item = sessoes[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: const BorderSide(color: Color(0xffd1dedb)),
                    ),
                    color: Colors.white,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xffe8eceb),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item["icone"] as IconData, color: const Color(0xff3a504b)),
                      ),
                      title: Text(
                        item["titulo"] as String,
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                      ),
                      subtitle: Text(item["tempo"] as String),
                      trailing: const Icon(Icons.play_circle_fill, color: Color(0xff3a504b), size: 36),
                      onTap: () {
                        // Ação ao clicar em uma sessão de meditação
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Iniciando: ${item['titulo']}")),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}