import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ajudaAcesso extends StatelessWidget {
  const ajudaAcesso({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Center(
        child: Container(
          width: 300,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF1E4A43),
            borderRadius: BorderRadius.circular(8),
          ),
          child:  Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'DAROCHA',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.tealAccent,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'AJUDA\n'' PRIMEIRO ACESSO',
                style: TextStyle(fontSize: 10, color: Colors.white70),
              ),
              SizedBox(height: 30),
              Card(
                color: Colors.greenAccent,
                margin: const EdgeInsets.only(top: 20),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'Acesso com chave de pedido\n'
                    'Chave: Letras e números seguidos de hifen e\n'
                    'número final referente ao posto de cadastro.\n'
                    'Exemplo: CL32123-01\n'
                    'Senha: Composta de letras e/ou números.\n'
                    '\n'
                    'Acesso com chave de cliente\n'
                    'CPF: Apenas números(o sistema formatará\n'
                    'automaticamente.\n'
                    'Senha: Composta de letras e/ou números.\n'
                    '\n'
                    'Primeiro acesso ou esqueci a senha\n'
                    'Utilize o link abaixo para receber, no e-mail\n'
                    'cadastrado no laboratório, uma senha provisória\n'
                    'Senha: Composta de letras e/ou números.\n',
                    style: TextStyle(
                      fontSize: 8,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height:10),
              
              ElevatedButton(
                    onPressed: (){
                      context.push('/login');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                    ),
                    child: const Text('VOLTAR'),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}