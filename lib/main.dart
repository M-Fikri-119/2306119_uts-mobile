import 'package:adventurer_guild/models/quest_item.dart';
import 'package:adventurer_guild/pages/login_page.dart';
import 'package:adventurer_guild/pages/quest_page.dart';
import 'package:adventurer_guild/widgets/detail_quest_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513), // Saddle brown for RPG feel
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF1a1a1a), // Dark background
        textTheme: GoogleFonts.cinzelTextTheme().apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFF2d2d2d),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF8B4513),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFFDAA520), width: 2), // Gold border
            ),
            elevation: 5,
            shadowColor: Colors.black,
          ),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF2d2d2d),
          elevation: 5,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: const BorderSide(color: Color(0xFFDAA520), width: 1),
          ),
        ),
      ),
      initialRoute: "/",
      onGenerateRoute: (settings) {
        if (settings.name == "/") {
          return MaterialPageRoute(builder: (context) => const LoginPage());
        }

        if (settings.name == "/home") {
          if (settings.arguments == null || settings.arguments is! Map) {
            return MaterialPageRoute(builder: (context) => const LoginPage());
          }
          final args = Map<String, dynamic>.from(settings.arguments as Map);
          return MaterialPageRoute(builder: (context) => MyApp(userData: args));
        }

        if (settings.name == "/detail") {
          final args = settings.arguments;
          if (args is QuestItem) {
            return MaterialPageRoute(
              builder: (context) => DetailQuestWidget(quest: args),
            );
          }
          return MaterialPageRoute(
            builder: (context) => const Scaffold(
              body: Center(child: Text('Quest detail not found')),
            ),
          );
        }
        return null;
      },
    ),
  );
}

class MyApp extends StatefulWidget {
  final Map<String, dynamic> userData;
  const MyApp({super.key, required this.userData});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    final String name = widget.userData['name'];
    final int level = widget.userData['level'];
    final String rank = widget.userData['rank'];
    final String role = widget.userData['role'];
    return Scaffold(
      backgroundColor: colorSheme.surface,
      appBar: AppBar(
        title: Text(
          "MMORPG Adventur",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: colorSheme.onPrimaryContainer,
          ),
        ),
        backgroundColor: colorSheme.primaryContainer,
      ),
      body: QuestPage(name: name, level: level, rank: rank, role: role),
    );
  }
}
