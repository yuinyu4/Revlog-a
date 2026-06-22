import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'app.dart';
import 'src/core/app_session.dart';
import 'src/data/mock_repository.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 한국어 날짜 포맷(DateFormat(..., 'ko')) 사용을 위한 로케일 데이터 초기화
  await initializeDateFormatting('ko', null);

  // 로그인/온보딩 영속 상태 로드 — 앱 재시작 시 초기 설정 반복 방지
  await AppSession.instance.load();
  // 로컬 데이터(프로필·친구) 로드
  await MockRepository.instance.loadPersisted();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(
    const ProviderScope(
      child: RevlogApp(),
    ),
  );
}
