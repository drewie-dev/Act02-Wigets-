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
  // Variable to manage the current theme mode
  ThemeMode _themeMode = ThemeMode.system;

  // Method to toggle the theme
  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = _themeMode == ThemeMode.dark;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',

      // Light theme
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[200],
      ),

      // Dark theme
      darkTheme: ThemeData.dark(),

      themeMode: _themeMode,

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated container (Task 1 + Task 3)
              AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: 300,
                height: 200,
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  // Container is gray in light mode and white in dark mode
                  color: isDarkMode ? Colors.white : Colors.grey,
                  borderRadius: BorderRadius.circular(20),
                ),
                alignment: Alignment.center,
                child: const Text(
                  // Displayed text
                  'Mobile App Development Testing',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                // Theme Text
                'Theme Settings',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 10),

              // Icon and switch with labels
              Column(
                children: [
                  // Row containing sun icon, switch, and moon icon
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Light icon
                      const Icon(Icons.wb_sunny), 

                      const SizedBox(width: 10),

                      Switch(
                        value: isDarkMode,
                        onChanged: (bool value) {
                          changeTheme(
                            value ? ThemeMode.dark : ThemeMode.light,
                          );
                        },
                      ),

                      const SizedBox(width: 10),
                      // Moon icon represents dark mode
                      const Icon(Icons.nightlight_round), 
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    // Indicating labels
                    isDarkMode ? 'Dark Mode' : 'Light Mode', 
                    style: const TextStyle(fontSize: 14),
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
