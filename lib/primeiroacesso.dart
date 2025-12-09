import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/usuario.dart';

class PrimeiroAcessoPage extends StatefulWidget {
  const PrimeiroAcessoPage({super.key});

  @override
  State<PrimeiroAcessoPage> createState() => _PrimeiroAcessoPageState();
}

class _PrimeiroAcessoPageState extends State<PrimeiroAcessoPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController cpfController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();

  bool cpfJaExiste(String cpf) {
    var box = Hive.box<Usuario>('contas');
    return box.values.any((usuario) => usuario.cpf == cpf);
  }

  Future<void> salvarConta() async {
    if (_formKey.currentState!.validate()) {
      var box = Hive.box<Usuario>('contas');

      if (cpfJaExiste(cpfController.text)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('CPF já cadastrado!'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      final usuario = Usuario(
        nome: nomeController.text.trim(),
        cpf: cpfController.text.trim(),
        email: emailController.text.trim(),
        senha: senhaController.text.trim(),
        codigo: '', 
      );

      await box.add(usuario);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Conta criada com sucesso!')),
      );

      Navigator.pop(context); 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Primeiro Acesso")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                TextFormField(
                  controller: nomeController,
                  decoration: const InputDecoration(
                    labelText: "Nome",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Digite seu nome' : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: cpfController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "CPF",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Digite seu CPF' : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "E-mail",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Digite seu e-mail' : null,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: senhaController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Senha",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) =>
                      value == null || value.isEmpty ? 'Digite sua senha' : null,
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: salvarConta,
                  child: const Text("Criar Conta"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
