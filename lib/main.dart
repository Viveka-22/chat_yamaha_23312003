import 'package:chat_yamaha_23312003/screens/ai_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized(); // Pastikan binding sudah siap
  
  // Load environment variables
  await dotenv.load(fileName: ".env");
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ProviderScope(
      child: MaterialApp(
        title: "Project Riverpod",
        debugShowCheckedModeBanner: false,
        home: AiScreen(), // Menggunakan AiScreen untuk chat AI
      ),
    );
  }
}