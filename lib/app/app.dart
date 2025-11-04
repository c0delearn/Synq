import 'package:flutter/material.dart';
import 'package:synq/app/router.dart';

class SynqApp extends StatelessWidget {
  const SynqApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Synq',
      theme: ThemeData.dark(),
      routerConfig: appRouter,
    );
  }
}
