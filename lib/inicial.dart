import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ExameResultadoPage extends StatelessWidget {
  const ExameResultadoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 39, 160, 140),

      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Image.asset(
                "assets/image/logo.png",
                height: 120,
              ),
            ),

            GestureDetector(
              onTap: () {
                context.go('/login');  
              },
              child: Container(
                width: double.infinity,
                color: const Color(0xFF1B8A76),
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: const Text(
                  "RESULTADO EXAMES",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),


            const SizedBox(height: 20),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F2EF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  Image.asset(
                    "assets/image/cartao.jpg",
                    width: 140,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "Com esse cartão você recebe descontos nos exames laboratoriais, ecografias e vacinas. "
                      "Tudo no mesmo local? Sim, uma exclusividade nossa.\n"
                      "Solicite seu cartão cliente amigo em nossa recepção.",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F2EF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(
                    "assets/image/laboratorio.jpg",
                    width: 140,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      "NÓS FAZEMOS MAIS DO QUE EXAMES LABORATORIAIS.\n\n"
                      "Apoiamos, com frequência mensal, projetos sociais, culturais e esportivos. "
                      "É nossa contrapartida para a comunidade na qual estamos inseridos.",
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Estamos acima da média!",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  "assets/image/media.jpg",
                  width: 500,
                  fit: BoxFit.contain,
                ),
                const SizedBox(width: 50),
                Image.asset(
                  "assets/image/great.jpg",
                  width: 120,
                  fit: BoxFit.contain,
                ),
              ],
            ),

            const SizedBox(height: 40),
            Container(
              width: double.infinity,
              color: Colors.teal[50],
              padding: const EdgeInsets.all(16),
              child: const Column(
                children: [
                  Text(
                    "Rua Coronel Pacheco, 620 Torres/RS",
                    style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Whats: (51) 98683-2372",
                    style: TextStyle(fontSize: 14, color: Colors.teal),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
