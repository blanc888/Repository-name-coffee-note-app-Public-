
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'models/brew_record.dart';
import 'models/coffee_bean.dart';
import 'pages/home_page.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  Hive.registerAdapter(BrewRecordAdapter());
  Hive.registerAdapter(CoffeeBeanAdapter());

  await Hive.openBox<BrewRecord>('records');
  await Hive.openBox<CoffeeBean>('beans');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const MainTabPage(),
    );
  }
}
