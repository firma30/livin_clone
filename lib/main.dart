import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart';
import 'package:intl/date_symbol_data_local.dart' as intl;
import 'package:livin/utils/account_detail_screen.dart';
// import 'package:livin/utils/account_detail_screen.dart';
import 'package:livin/utils/dashboard.dart';
import 'package:livin/utils/login_screen.dart';
import 'package:livin/utils/splash.dart';
import 'package:livin/utils/transfer_rupiah_screen.dart';

// import 'screens/dashboard_screen.dart'; // ganti jika root screen beda

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Locale Indonesia untuk DateFormat/NumberFormat
  Intl.defaultLocale = 'id_ID';
  await intl.initializeDateFormatting('id_ID', null);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Livin Clone',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('id', 'ID'),
        Locale('en', 'US'),
      ],
      locale: const Locale('id', 'ID'),
      home: const SplashScreen(),
    );
  }
}
