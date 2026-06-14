import 'dart:io';

void main() {
  final libDir = Directory('lib');

  if (!libDir.existsSync()) {
    print('❌ Không tìm thấy thư mục lib/');
    exit(1);
  }

  final vietnameseRegex = RegExp(
    r'[àáạảãâầấậẩẫăằắặẳẵ'
    r'èéẹẻẽêềếệểễ'
    r'ìíịỉĩ'
    r'òóọỏõôồốộổỗơờớợởỡ'
    r'ùúụủũưừứựửữ'
    r'ỳýỵỷỹ'
    r'đÀÁẠẢÃÂẦẤẬẨẪĂẰẮẶẲẴ'
    r'ÈÉẸẺẼÊỀẾỆỂỄ'
    r'ÌÍỊỈĨ'
    r'ÒÓỌỎÕÔỒỐỘỔỖƠỜỚỢỞỠ'
    r'ÙÚỤỦŨƯỪỨỰỬỮ'
    r'ỲÝỴỶỸĐ]',
  );

  final ignoreFilePatterns = [
    RegExp(r'\.g\.dart$'),
    RegExp(r'\.gen\.dart$'),
    RegExp(r'\.freezed\.dart$'),
  ];

  final ignoreDirs = [
    'generated',
    'gen',
    'l10n',
    '.dart_tool',
  ];

  for (final entity in libDir.listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;

    final path = entity.path.replaceAll('\\', '/');

    if (ignoreDirs.any((d) => path.contains('/$d/'))) continue;
    if (ignoreFilePatterns.any((p) => p.hasMatch(path))) continue;

    final lines = entity.readAsLinesSync();
    bool inBlockComment = false;

    for (var i = 0; i < lines.length; i++) {
      String line = lines[i];

      // ===============================
      // Handle block comment /* ... */
      // ===============================
      if (inBlockComment) {
        if (line.contains('*/')) {
          inBlockComment = false;
          line = line.substring(line.indexOf('*/') + 2);
        } else {
          continue;
        }
      }

      if (line.contains('/*')) {
        inBlockComment = true;
        line = line.substring(0, line.indexOf('/*'));
      }

      // ===============================
      // Remove single-line comments
      // Covers both // and ///
      // ===============================
      line = line.replaceAll(RegExp(r'//.*'), '');

      // ===============================
      // Ignore RegExp(...)
      // ===============================
      if (line.contains('RegExp(')) continue;

      // ===============================
      // Check Vietnamese characters
      // ===============================
      if (vietnameseRegex.hasMatch(line)) {
        print('''
📄 File: $path
📍 Line: ${i + 1}
❗ Nội dung: ${line.trim()}
''');
      }
    }
  }

  print('✅ Hoàn tất kiểm tra tiếng Việt (đã bỏ qua //, ///, /* */ và RegExp)');
}
