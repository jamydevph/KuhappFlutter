import 'package:flutter/material.dart';

class KuhappApp extends StatelessWidget {
  const KuhappApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Kuhapp',
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: Center(child: Text('Kuhapp'))),
    );
  }
}
