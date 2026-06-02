import 'package:flutter/material.dart';
import 'package:llm_chatbot_app/presentation/provider/chat_provider.dart';
import 'package:llm_chatbot_app/presentation/screen/splash_screen/splash_screen.dart';

import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ChatProvider()),
       // ChangeNotifierProvider(create: (context) => ImageGenProvider()),
      ],
      child: MaterialApp(
        title: 'LLM ChatBot AI ',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: SplashScreen(),
      ),
    );
  }
}