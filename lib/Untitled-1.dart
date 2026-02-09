import 'package:flutter/material.dart';

void main() {
  runApp(const RunMyApp());
}

class RunMyApp extends StatefulWidget {
  const RunMyApp({super.key});

  @override
  State<RunMyApp> createState() => _RunMyAppState();
}

class _RunMyAppState extends State<RunMyApp> {
  // Tracks the current theme mode (Light/Dark/System)
  ThemeMode _themeMode = ThemeMode.light; // start as light for clarity

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',

      // Light Theme
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[200], // light background
      ),

      // Dark Theme
      darkTheme: ThemeData.dark(),

      // This is what actually switches the app theme
      themeMode: _themeMode,

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ---------- Task 1 + Task 3: AnimatedContainer with 500ms ----------
              AnimatedContainer(
                duration: const Duration(milliseconds: 500), // Task 3
                width: 300,
                height: 200,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  // Requirement: Light = Grey, Dark = White
                  color: _themeMode == ThemeMode.dark ? Colors.white : Colors.grey,
                  borderRadius: BorderRadius.circular(30),
                ),
                alignment: Alignment.center,

                // Requirement: Text font size 18
                child: Text(
                  'Mobile App Development Testing',
                  style: const TextStyle(
                    fontSize: 18,
                    color: Colors.black, // ensures readable on grey/white box
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Choose the Theme:',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 10),

              // ---------- Task 2 + Task 4: Switch + Dynamic Icon ----------
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _themeMode == ThemeMode.dark
                        ? Icons.nightlight_round
                        : Icons.wb_sunny,
                  ),
                  const SizedBox(width: 10),

                  Switch(
                    value: _themeMode == ThemeMode.dark,
                    onChanged: (isDark) {
                      setState(() {
                        _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
