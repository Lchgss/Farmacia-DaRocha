import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'models/usuario.dart';

class RecuperarSenhaPage extends StatefulWidget {
  const RecuperarSenhaPage({super.key});

  @override
  State<RecuperarSenhaPage> createState() => _RecuperarSenhaPageState();
}

class _RecuperarSenhaPageState extends State<RecuperarSenhaPage> {
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController codigoController = TextEditingController();
  final TextEditingController novaSenhaController = TextEditingController();
  final contasBox = Hive.box<Usuario>('contas');

  void recuperarSenha() {
  final cpf = cpfController.text.trim();
  final codigo = codigoController.text.trim();
  final novaSenha = novaSenhaController.text.trim();

  if (cpf.isEmpty || codigo.isEmpty || novaSenha.isEmpty) {
    mostrarAlerta("Preencha todos os campos!");
    return;
  }

  final usuarioIndex = contasBox.values
      .toList()
      .indexWhere((u) => u.cpf == cpf && u.codigo == codigo);

  if (usuarioIndex == -1) {
    mostrarAlerta("Usuario não encontrado");
    return;
  }

  final usuario = contasBox.getAt(usuarioIndex)!;

  usuario.senha = novaSenha;
  usuario.save(); 

  mostrarAlertaSucesso("Senha alterada com sucesso!");
}
  void mostrarAlerta(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Atenção"),
        content: Text(msg),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
    );
  }

  void mostrarAlertaSucesso(String msg) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Sucesso"),
        content: Text(msg),
        actions: [
          TextButton(
            child: const Text("OK"),
            onPressed: () {
              Navigator.pop(context); 
              Navigator.pop(context); 
            },
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recuperar Senha")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: cpfController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "CPF",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: codigoController,
              decoration: const InputDecoration(
                labelText: "Codigo",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            TextField(
              controller: novaSenhaController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Nova Senha",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: recuperarSenha,
              child: const Text("Salvar Senha"),
            )
          ],
        ),
      ),
    );
  }
}
