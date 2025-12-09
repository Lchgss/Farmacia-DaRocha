import 'package:flutter/material.dart';
import 'models/usuario.dart';

class EditarContaPage extends StatefulWidget {
  final Usuario usuario;

  const EditarContaPage({
    super.key,
    required this.usuario,
  });

  @override
  State<EditarContaPage> createState() => _EditarContaPageState();
}

class _EditarContaPageState extends State<EditarContaPage> {
  late TextEditingController nomeCtrl;
  late TextEditingController nascCtrl;
  late TextEditingController endCtrl;
  late TextEditingController numeroCtrl;
  late TextEditingController bairroCtrl;
  late TextEditingController telCtrl;
  late TextEditingController telFixoCtrl;

  @override
  void initState() {
    super.initState();

    nomeCtrl = TextEditingController(text: widget.usuario.nome);
    nascCtrl = TextEditingController(text: widget.usuario.dataNasc ?? "");
    endCtrl = TextEditingController(text: widget.usuario.endereco ?? "");
    numeroCtrl = TextEditingController(text: widget.usuario.numero ?? "");
    bairroCtrl = TextEditingController(text: widget.usuario.bairro ?? "");
    telCtrl = TextEditingController(text: widget.usuario.telefone ?? "");
    telFixoCtrl = TextEditingController(text: widget.usuario.telefoneFixo ?? "");
  }

  Future<void> salvar() async {
    widget.usuario.nome = nomeCtrl.text;
    widget.usuario.dataNasc = nascCtrl.text;
    widget.usuario.endereco = endCtrl.text;
    widget.usuario.numero = numeroCtrl.text;
    widget.usuario.bairro = bairroCtrl.text;
    widget.usuario.telefone = telCtrl.text;
    widget.usuario.telefoneFixo = telFixoCtrl.text;

    await widget.usuario.save();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Dados atualizados com sucesso!")),
    );
  }

  Future<void> excluirTelefoneFixo() async {
    telFixoCtrl.text = "";
    widget.usuario.telefoneFixo = "";
    await widget.usuario.save();

    setState(() {});

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Telefone fixo removido!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              color: const Color(0xFF1E4A43),
              padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        "assets/logo.png",
                        height: 45,
                      ),
                      const SizedBox(width: 10),
                      const Text(
                        'DAROCHA',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.tealAccent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Olá, ${widget.usuario.nome}\nSeja Bem Vindo!!",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      Column(
                        children: [
                          CircleAvatar(
                            radius: 35,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.person,
                                size: 40, color: Colors.grey[800]),
                          ),
                          const SizedBox(height: 4),
                          TextButton(
                            onPressed: () {},
                            child: const Text("Editar imagem",
                                style: TextStyle(
                                    fontSize: 11, color: Colors.white)),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("Excluir Imagem",
                                style: TextStyle(
                                    fontSize: 11, color: Colors.white)),
                          ),
                        ],
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 15),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                menuButton("MEUS DADOS"),
                const SizedBox(width: 12),
                menuButton("RESULTADO EXAME"),
              ],
            ),

            const SizedBox(height: 20),

            campoEditable("NOME", nomeCtrl),
            campoEditable("NASCIMENTO", nascCtrl),
            campoEditable(
              "CPF",
              TextEditingController(text: widget.usuario.cpf),
              enabled: false,
            ),
            campoEditable("ENDEREÇO", endCtrl),
            campoEditable("NÚMERO", numeroCtrl),
            campoEditable("BAIRRO / CIDADE", bairroCtrl),
            campoEditable("TELEFONE", telCtrl),

            campoEditable(
              "TELEFONE FIXO",
              telFixoCtrl,
              mostrarExcluir: true,
              onExcluir: excluirTelefoneFixo,
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: salvar,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green[700],
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
              ),
              child: const Text("SALVAR ALTERAÇÕES"),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(12),
              color: const Color(0xFFD6C9B1),
              child: const Column(
                children: [
                  Text(
                    'Rua Coronel Pacheco, 620 Torres/RS',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Whats: (51) 98683-2372',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget menuButton(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFFD6C9B1),
      ),
      child: Text(
        text,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget campoEditable(
    String label,
    TextEditingController controller, {
    bool enabled = true,
    bool mostrarExcluir = false,
    VoidCallback? onExcluir,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black26),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(label,
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
          ),
          Expanded(
            flex: 4,
            child: TextField(
              controller: controller,
              enabled: enabled,
              decoration: InputDecoration(
                filled: true,
                fillColor: enabled ? Colors.grey.shade200 : Colors.grey[400],
                contentPadding: const EdgeInsets.all(6),
                border: InputBorder.none,
              ),
            ),
          ),

          if (mostrarExcluir)
            TextButton(
              onPressed: onExcluir,
              child: const Text(
                "Excluir",
                style: TextStyle(fontSize: 12, color: Colors.red),
              ),
            ),
        ],
      ),
    );
  }
}