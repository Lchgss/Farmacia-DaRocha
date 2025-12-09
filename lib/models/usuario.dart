import 'package:hive/hive.dart';

part 'usuario.g.dart';

@HiveType(typeId: 0)
class Usuario extends HiveObject {
  @HiveField(0)
  String nome;

  @HiveField(1)
  String cpf;

  @HiveField(2)
  String email;

  @HiveField(3)
  String senha;

  @HiveField(4)
  String codigo;

  @HiveField(5)
  String? fotoBase64;

  @HiveField(6)
  String? dataNasc;

  @HiveField(7)
  String? endereco;

  @HiveField(8)
  String? numero;

  @HiveField(9)
  String? bairro;

  @HiveField(10)
  String? telefone;

  @HiveField(11)
  String? telefoneFixo;

  Usuario({
    required this.nome,
    required this.cpf,
    required this.email,
    required this.senha,
    required this.codigo,
    this.fotoBase64,
    this.dataNasc,
    this.endereco,
    this.numero,
    this.bairro,
    this.telefone,
    this.telefoneFixo,
  });
}
