import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/usuario.dart';
import 'package:open_filex/open_filex.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'dart:convert';

class UsuarioPage extends StatefulWidget {
  const UsuarioPage({super.key});

  @override
  State<UsuarioPage> createState() => _UsuarioPageState();
}

class _UsuarioPageState extends State<UsuarioPage> {
  Usuario? usuario;
  int _paginaAtual = 0; 
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    carregarUsuario();
  }

  Future<void> carregarUsuario() async {
    var session = await Hive.openBox('session');
    var contas = Hive.box<Usuario>('contas');

    final userId = session.get('usuarioLogado');

    if (userId != null) {
      setState(() {
        usuario = contas.get(userId);
      });
    }
    if (usuario != null) {
    controllers["NOME"]!.text = usuario!.nome;
    controllers["NASCIMENTO"]!.text = usuario!.dataNasc ?? "";
    controllers["CPF"]!.text = usuario!.cpf;
    controllers["ENDEREÇO"]!.text = usuario!.endereco ?? "";
    controllers["NÚMERO"]!.text = usuario!.numero ?? "";
    controllers["BAIRRO / CIDADE"]!.text = usuario!.bairro ?? "";
    controllers["TELEFONE"]!.text = usuario!.telefone ?? "";
    controllers["TELEFONE FIXO"]!.text = usuario!.telefoneFixo ?? "";
  }

  }
  bool validarData(String data) {
    return RegExp(r'^([0-2][0-9]|3[0-1])/([0][1-9]|1[0-2])/(\d{4})$').hasMatch(data);
  }
  bool validarTelefone(String telefone) {
  String numeros = telefone.replaceAll(RegExp(r'\D'), '');
  return numeros.length >= 8;
}

  Future<void> _editarImagem() async {
    if (usuario == null) return;

    final XFile? imagemSelecionada = await _picker.pickImage(source: ImageSource.gallery);

    if (imagemSelecionada != null) {
      final bytes = await imagemSelecionada.readAsBytes();
      final base64String = base64Encode(bytes);
      setState(() {
        usuario!.fotoBase64 = base64String;
      });
    }
  }
    bool modoEdicao = false;

  final Map<String, TextEditingController> controllers = {
    "NOME": TextEditingController(),
    "NASCIMENTO": TextEditingController(),
    "CPF": TextEditingController(),
    "ENDEREÇO": TextEditingController(),
    "NÚMERO": TextEditingController(),
    "BAIRRO / CIDADE": TextEditingController(),
    "TELEFONE": TextEditingController(),
    "TELEFONE FIXO": TextEditingController(),
  };

  Future<List<File>> listarExamesDoUsuario(String cpf) async {
  final dir = Directory(
    //Caminho para pasta onde estão os exames//
    r'G:\Users\luizh\Desktop\Luiz\Projetos VSCode\exames',
    //
  );

  if (!await dir.exists()) {
    return [];
  }
  final arquivos = dir
      .listSync()
      .whereType<File>()
      .where((f) {
        final nome = f.uri.pathSegments.last;

        if (!nome.endsWith('.pdf')) return false;

        final base = nome.substring(0, nome.length - 4);

        final cpfArquivo = base.contains('-') ? base.split('-').first : base;

        return cpfArquivo == cpf;
      })
      .toList();

  return arquivos;
}
  Widget info(String label, String data) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 12)),
        Text(
          data,
          style: const TextStyle(
              color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 39, 160, 140),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E4A43),
        title: const Text("Área do Paciente"),
      ),
      body: usuario == null
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ElevatedButton(
                        onPressed: () => setState(() => _paginaAtual = 0),
                        child: const Text("Minha Conta"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _paginaAtual == 0
                              ? Colors.tealAccent
                              : Colors.white24,
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () => setState(() => _paginaAtual = 1),
                        child: const Text("Exames"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _paginaAtual == 1
                              ? Colors.tealAccent
                              : Colors.white24,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Expanded(
                  child: _paginaAtual == 0
                      ? _paginaMinhaConta()
                      : _paginaExames(),
                ),
              ],
            ),
    );
  }
  Widget _paginaMinhaConta() {
  return SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.centerRight,
          child: ElevatedButton(
            onPressed: () {
              setState(() {
                modoEdicao = !modoEdicao;
              });
            },
            child: Text(modoEdicao ? "Bloquear" : "Editar"),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey[200],
              backgroundImage: (usuario!.fotoBase64 != null &&
                      usuario!.fotoBase64!.isNotEmpty)
                  ? MemoryImage(base64Decode(usuario!.fotoBase64!))
                  : null,
              child: (usuario!.fotoBase64 == null ||
                      usuario!.fotoBase64!.isEmpty)
                  ? const Icon(Icons.person, size: 40)
                  : null,
            ),

            const SizedBox(width: 12),
            Column(
              children: [
                TextButton(
                  onPressed: modoEdicao ? _editarImagem : null,
                  child: const Text("Editar imagem",
                      style: TextStyle(fontSize: 12, color: Colors.white)),
                ),
                TextButton(
                  onPressed: modoEdicao
                      ? () {
                          setState(() {
                            usuario!.fotoBase64 = null;
                          });
                        }
                      : null,
                  child: const Text("Excluir imagem",
                      style: TextStyle(fontSize: 12, color: Colors.red)),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 20),
        _campo("NOME", enabled: modoEdicao),
        _campo("NASCIMENTO", enabled: modoEdicao),
        _campo("CPF", enabled: false),
        _campo("ENDEREÇO", enabled: modoEdicao),
        _campo("NÚMERO", enabled: modoEdicao),
        _campo("BAIRRO / CIDADE", enabled: modoEdicao),
        _campo("TELEFONE", enabled: modoEdicao),
        _campo("TELEFONE FIXO",
            enabled: modoEdicao,
            extraButton: modoEdicao
                ? TextButton(
                    onPressed: () {
                      controllers["TELEFONE FIXO"]!.clear();
                      setState(() {});
                    },
                    child: const Text("Excluir",
                        style: TextStyle(color: Colors.red)),
                  )
                : null),

        const SizedBox(height: 20),
        ElevatedButton.icon(
          onPressed: !modoEdicao
              ? null
              : () {
                  if (!validarData(controllers["NASCIMENTO"]!.text)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                              Text("Data inválida! Use o formato dd/mm/aaaa")),
                    );
                    return;
                  }
                  if (!validarTelefone(controllers["TELEFONE"]!.text)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content: Text("Telefone inválido")),
                    );
                    return;
                  }
                  usuario!
                    ..nome = controllers["NOME"]!.text
                    ..dataNasc = controllers["NASCIMENTO"]!.text
                    ..endereco = controllers["ENDEREÇO"]!.text
                    ..numero = controllers["NÚMERO"]!.text
                    ..bairro = controllers["BAIRRO / CIDADE"]!.text
                    ..telefone = controllers["TELEFONE"]!.text
                    ..telefoneFixo = controllers["TELEFONE FIXO"]!.text;

                  usuario!.save();
                  setState(() {
                    modoEdicao = false;
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Dados salvos!!!!")),
                  );
                },
          icon: const Icon(Icons.save),
          label: const Text("Salvar"),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.tealAccent,
            foregroundColor: Colors.black,
            padding:
                const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
          ),
        ),
      ],
    ),
  );
}
  Widget _campo(String label, {bool enabled = true, Widget? extraButton}) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
    margin: const EdgeInsets.symmetric(vertical: 4),
    decoration: BoxDecoration(
      color: Colors.white,
      border: Border.all(color: Colors.black26),
    ),
    child: Row(
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
        Expanded(
          flex: 4,
          child: TextField(
            controller: controllers[label],
            enabled: enabled,
            decoration: InputDecoration(
              filled: true,
              fillColor: enabled ? Colors.grey.shade200 : Colors.grey[400],
              contentPadding: const EdgeInsets.all(6),
              border: InputBorder.none,
            ),
          ),
        ),
        if (extraButton != null) extraButton,
      ],
    ),
  );
}
  Widget _paginaExames() {
    return FutureBuilder<List<File>>(
      future: listarExamesDoUsuario(usuario!.cpf),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(
              child: CircularProgressIndicator(color: Colors.white));
        }
        final exames = snapshot.data!;
        if (exames.isEmpty) {
          return const Center(
            child: Text(
              "Nenhum exame disponivel",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
          );
        }
        return ListView.builder(
          itemCount: exames.length,
          itemBuilder: (context, index) {
            final file = exames[index];
            final nomeArquivo = file.uri.pathSegments.last;
            return Card(
              color: const Color(0xFF1E4A43),
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: ListTile(
                title: Text(nomeArquivo,
                    style: const TextStyle(color: Colors.white, fontSize: 18)),
                trailing: const Icon(Icons.picture_as_pdf, color: Colors.red),
                onTap: () {
                  OpenFilex.open(file.path);
                },
              ),
            );
          },
        );
      },
    );
  }
}
