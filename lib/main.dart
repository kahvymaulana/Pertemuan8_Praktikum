import 'package:flutter/material.dart';
import 'package:per8/homepage.dart';
import 'package:per8/themesprovider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => Themesprovider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Themesprovider>(
      builder: (context, value, child) {
        return MaterialApp(
          title: 'Theme + SharedPreferences',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.tema,
          debugShowCheckedModeBanner: false,
          home: HomePage(),
        );
      },
    );
  }
}
