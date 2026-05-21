import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screen/map_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness:
          Brightness.dark,
    ),
  );

  runApp(const BandungExploreApp());
}

class BandungExploreApp extends StatelessWidget {
  const BandungExploreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bandung Explore',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB42318),
        ),
      ),
      home: const MapScreen(),
    );
  }
}