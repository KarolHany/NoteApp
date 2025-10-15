import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:noteapp/feature/logic/providers/note_provider.dart';
import 'package:noteapp/feature/presentation/screen/home_screen.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  
  // Create and initialize the provider
  final noteProvider = NoteProvider();
  await noteProvider.initializeHive();

  runApp(
    ChangeNotifierProvider.value(
      value: noteProvider,
      child: DevicePreview(
        enabled: !kReleaseMode,
        builder: (context) => NoteApp(),
      ),
    ),
  );
}

class NoteApp extends StatelessWidget {
  const NoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Color(0xFFF3CCFF),
        fontFamily: 'Cairo',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6A1B9A),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}
