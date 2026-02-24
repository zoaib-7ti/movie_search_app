import 'package:flutter/material.dart';
import 'package:provider/provider.dart';  // Add this
import 'screens/search_screen.dart';
import 'movie_provder.dart';  // Add this

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(  // 🔴 WRAP with Provider
      providers: [
        ChangeNotifierProvider(create: (_) => MovieProvider()),
      ],
      child: MaterialApp(
        title: 'Movie Search',
        theme: ThemeData.dark().copyWith(
          primaryColor: Colors.deepPurple,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.deepPurple,
            elevation: 0,
          ),
        ),
        home:  SearchScreen(),
      ),
    );
  }
}