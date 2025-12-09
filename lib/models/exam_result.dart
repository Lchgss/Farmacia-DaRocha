import 'package:hive/hive.dart';

part 'exam_result.g.dart';

@HiveType(typeId: 1)
class ExamResult extends HiveObject {
  @HiveField(0)
  String cpf;

  @HiveField(1)
  String examName;

  @HiveField(2)
  String filePath;

  @HiveField(3)
  DateTime date;

  ExamResult({
    required this.cpf,
    required this.examName,
    required this.filePath,
    required this.date,
  });
}
