// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usuario.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class UsuarioAdapter extends TypeAdapter<Usuario> {
  @override
  final int typeId = 0;

  @override
  Usuario read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Usuario(
      nome: fields[0] as String,
      cpf: fields[1] as String,
      email: fields[2] as String,
      senha: fields[3] as String,
      codigo: fields[4] as String,
      fotoBase64: fields[5] as String?,
      dataNasc: fields[6] as String?,
      endereco: fields[7] as String?,
      numero: fields[8] as String?,
      bairro: fields[9] as String?,
      telefone: fields[10] as String?,
      telefoneFixo: fields[11] as String?,
    );
  }

  @override
  void write(BinaryWriter writer, Usuario obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.nome)
      ..writeByte(1)
      ..write(obj.cpf)
      ..writeByte(2)
      ..write(obj.email)
      ..writeByte(3)
      ..write(obj.senha)
      ..writeByte(4)
      ..write(obj.codigo)
      ..writeByte(5)
      ..write(obj.fotoBase64)
      ..writeByte(6)
      ..write(obj.dataNasc)
      ..writeByte(7)
      ..write(obj.endereco)
      ..writeByte(8)
      ..write(obj.numero)
      ..writeByte(9)
      ..write(obj.bairro)
      ..writeByte(10)
      ..write(obj.telefone)
      ..writeByte(11)
      ..write(obj.telefoneFixo);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is UsuarioAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
