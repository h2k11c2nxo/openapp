import 'dart:io';

Future<void> main(List<String> arguments) async {
  if (arguments.isEmpty) {
    print('❌ Vui lòng nhập tên đường dẫn page. Ví dụ: ordering/cart');
    return;
  }

  final input = arguments.first.trim().replaceAll('\\', '/');
  final parts = input.split('/');
  if (parts.isEmpty) {
    print('❌ Tên không hợp lệ.');
    return;
  }

  final useLazy = arguments.contains('--lazy');
  final injectAnnotation = useLazy ? '@LazySingleton()' : '@Injectable()';

  final fileName = parts.last;
  final className = _toPascalCase(fileName);
  final cubitName = '${className}Cubit';
  final stateName = '${className}State';
  final pageName = '${className}Page';

  final folderPath = './lib/presentation/${parts.join('/')}';
  final folder = Directory(folderPath);
  folder.createSync(recursive: true);

  final packageName = await _getPackageName() ?? 'your_package_name';

  // ========== PAGE ==========
  final pageContent =
      '''
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:$packageName/presentation/common/pages/base_page.dart';
import 'package:$packageName/presentation/${parts.join('/')}/${fileName}_cubit.dart';

@RoutePage()
class $pageName extends BasePage<$cubitName, $stateName> {
  const $pageName({super.key});

  @override
  BasePageState createState() => _${pageName}State();
}

class _${pageName}State extends BasePageState<$pageName, $cubitName, $stateName> {
  @override
  Widget builder(BuildContext context, $cubitName cubit, $stateName state) {
    return Scaffold();
  }
}
''';

  // ========== CUBIT ==========
  final cubitContent =
      '''
import 'package:injectable/injectable.dart';
import 'package:$packageName/core/bloc/base_cubit.dart';
import 'package:$packageName/core/bloc/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:$packageName/core/error/error_entity.dart';

part '${fileName}_state.dart';
part '${fileName}_cubit.freezed.dart';

$injectAnnotation
class $cubitName extends BaseCubit<$stateName> {
  $cubitName() : super( $stateName());
}
''';

  // ========== STATE ==========
  final stateContent =
      '''
part of '${fileName}_cubit.dart';

@freezed
sealed class $stateName  with _\$$stateName implements BaseState {
   $stateName._();
   factory $stateName({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
  }) = _$stateName;
}
''';

  File('$folderPath/${fileName}_page.dart').writeAsStringSync(pageContent);
  File('$folderPath/${fileName}_cubit.dart').writeAsStringSync(cubitContent);
  File('$folderPath/${fileName}_state.dart').writeAsStringSync(stateContent);

  print('✅ Đã tạo template trong thư mục: $folderPath');
  print('👉 Annotation: $injectAnnotation');

  // ========== UPDATE ROUTER ==========
  final routerFile = File('./lib/config/navigation/app_navigation.dart');
  if (!routerFile.existsSync()) {
    print('⚠️ Không tìm thấy file router.dart để thêm route.');
  } else {
    final routerContent = await routerFile.readAsString();

    final importPath = "package:$packageName/ui/${parts.join('/')}/${fileName}_page.dart";
    final routeClassName = '${className}Route';

    final updatedContent = _addRouteToRouter(routerContent, importPath, routeClassName);

    routerFile.writeAsStringSync(updatedContent);
    print('✅ Đã thêm route: $routeClassName vào router.dart');
  }

  // ========== RUN BUILD RUNNER ==========
  print('🔧 Đang chạy: fvm flutter pub run build_runner build --delete-conflicting-outputs');
  final process = await Process.start('fvm', [
    'flutter',
    'pub',
    'run',
    'build_runner',
    'build',
    '--delete-conflicting-outputs',
  ], runInShell: true);

  await stdout.addStream(process.stdout);
  await stderr.addStream(process.stderr);
  final exitCode = await process.exitCode;

  if (exitCode == 0) {
    print('✅ build_runner chạy thành công.');
  } else {
    print('❌ build_runner lỗi với mã: $exitCode');
  }
}

String _toPascalCase(String input) {
  return input.split('_').map((e) => e.isEmpty ? '' : e[0].toUpperCase() + e.substring(1)).join();
}

Future<String?> _getPackageName() async {
  try {
    final pubspecFile = File('pubspec.yaml');
    if (!pubspecFile.existsSync()) return null;

    final lines = await pubspecFile.readAsLines();
    for (final line in lines) {
      final trimmed = line.trim();
      if (trimmed.startsWith('name:')) {
        return trimmed.split(':')[1].trim();
      }
    }
  } catch (_) {}
  return null;
}

String _addRouteToRouter(String content, String importPath, String routeClass) {
  // final importStatement = "import '$importPath';";
  //
  // // 1. Thêm import nếu chưa có
  // if (!content.contains(importStatement)) {
  //   final lastImportIndex = content.lastIndexOf(RegExp(r"^import .+;$", multiLine: true));
  //   if (lastImportIndex != -1) {
  //     final insertIndex = content.indexOf('\n', lastImportIndex) + 1;
  //     content = '${content.substring(0, insertIndex)}$importStatement\n${content.substring(insertIndex)}';
  //   } else {
  //     content = '$importStatement\n$content';
  //   }
  // }

  // 2. Thêm AutoRoute mới xuống cuối list routes => [...]
  final routeEntry = '    AutoRoute(page: $routeClass.page),';

  final routeListStart = content.indexOf('List<AutoRoute> get routes => [');
  if (routeListStart != -1) {
    final bracketOpen = content.indexOf('[', routeListStart);
    final bracketClose = content.indexOf('];', bracketOpen);
    if (!content.substring(bracketOpen, bracketClose).contains(routeEntry)) {
      final insertIndex = bracketClose;
      content = '${content.substring(0, insertIndex)}  \n$routeEntry${content.substring(insertIndex)}';
    }
  }

  return content;
}
