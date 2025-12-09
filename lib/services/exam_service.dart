import 'dart:io';
import 'dart:typed_data';
import 'package:hive/hive.dart';
import '../models/exam_result.dart';

class ExamService {
  static Future<void> saveExamResult({
    required String cpf,
    required Uint8List pdfBytes,
    required String examName,
  }) async {
    //Caminho para pasta onde estão os exames//
    final folderPath = r'G:\Users\luizh\Desktop\Luiz\Projetos VSCode\exames';
    //
    final examDir = Directory(folderPath);

    if (!await examDir.exists()) {
      await examDir.create(recursive: true);
    }

    final filePath =
        '$folderPath\\$cpf-${DateTime.now().millisecondsSinceEpoch}.pdf';

    final file = File(filePath);
    await file.writeAsBytes(pdfBytes);

    final box = Hive.box<ExamResult>('examResults');
    final exam = ExamResult(
      cpf: cpf,
      examName: examName,
      filePath: filePath,
      date: DateTime.now(),
    );
    box.add(exam);

    print('PDF salvo em: $filePath');
  }
}
