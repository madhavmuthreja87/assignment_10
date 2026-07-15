import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider4/listprovider.dart';
import 'package:provider4/screen1.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Listprovider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(title: 'Notes App'),
    );
  }
}
