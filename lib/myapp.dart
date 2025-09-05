import 'package:flutter/material.dart';

import 'features/post/presentation/widget/Home.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/home': (context) => const Home(),
      },
      initialRoute: '/home',
    );
  }
}