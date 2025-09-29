import 'package:flutter/material.dart';
import 'services/preferences_service.dart';
import 'screens/home_screen.dart';
import 'screens/settings_screen.dart'; // Import SettingsScreen
import 'utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = PreferencesService();
  final initialIsDark = await prefs.getIsDarkTheme() ?? true;
  runApp(MyApp(initialIsDark: initialIsDark));
}

class MyApp extends StatefulWidget {
  final bool initialIsDark;
  const MyApp({super.key, required this.initialIsDark});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late bool _isDarkTheme;

  @override
  void initState() {
    super.initState();
    _isDarkTheme = widget.initialIsDark;
  }

  void _toggleTheme(bool value) {
    setState(() {
      _isDarkTheme = value;
    });
    PreferencesService().setIsDarkTheme(value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CookBook',
      theme: ThemeData(
        brightness: _isDarkTheme ? Brightness.dark : Brightness.light,
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: _isDarkTheme ? kBackgroundColor : Colors.white,
        cardColor: _isDarkTheme ? kCardColor : Colors.grey[200],
        textTheme: TextTheme(
          titleLarge: kTitleStyle.copyWith(color: _isDarkTheme ? kTextColor : Colors.black),
          bodyMedium: kSubTitleStyle.copyWith(color: _isDarkTheme ? kSubTextColor : Colors.black54),
        ),
      ),
      home: const HomeScreen(),
      // Update navigation to pass the toggle function
      onGenerateRoute: (settings) {
        if (settings.name == '/settings') {
          return MaterialPageRoute(
            builder: (context) => SettingsScreen(toggleTheme: _toggleTheme, isDarkTheme: true,),
          );
        }
        return null;
      },
      debugShowCheckedModeBanner: false,
    );
  }
}