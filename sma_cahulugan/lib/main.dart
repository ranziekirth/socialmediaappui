import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/dash_board.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Remove status bar (time, wifi, battery)
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DashBoard(),
    );
  }
}