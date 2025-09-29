import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SettingsScreen extends StatefulWidget {
  final bool isDarkTheme; // Current theme state
  final Function(bool) toggleTheme; // Callback to toggle theme

  const SettingsScreen({
    super.key,
    required this.isDarkTheme,
    required this.toggleTheme,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _isDarkTheme; // Local state for the switch

  @override
  void initState() {
    super.initState();
    // Initialize with the current theme from parent
    _isDarkTheme = widget.isDarkTheme;
  }

  void _toggleTheme(bool value) {
    // Update local state
    setState(() {
      _isDarkTheme = value;
    });
    // Notify parent about theme change
    widget.toggleTheme(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _isDarkTheme ? Colors.grey[900] : Colors.grey[100],
      appBar: AppBar(
        title: Text(
          'Setting',
          style: TextStyle(
            color: _isDarkTheme ? Colors.white : Colors.black,
          ),
        ),
        backgroundColor: _isDarkTheme ? Colors.grey[900] : Colors.white,
        iconTheme: IconThemeData(
          color: _isDarkTheme ? Colors.white : Colors.black,
        ),
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Appearance',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _isDarkTheme ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: _isDarkTheme ? Colors.grey[800] : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Dark Mode',
                        style: TextStyle(
                          fontSize: 16,
                          color: _isDarkTheme ? Colors.white : Colors.black,
                        ),
                      ),
                      Switch(
                        value: _isDarkTheme,
                        onChanged: _toggleTheme,
                        activeColor: kPrimaryColor,
                        activeTrackColor: kPrimaryColor.withOpacity(0.5),
                        inactiveThumbColor: Colors.grey[400],
                        inactiveTrackColor: Colors.grey[300],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'About',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: _isDarkTheme ? Colors.white : Colors.black,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                decoration: BoxDecoration(
                  color: _isDarkTheme ? Colors.grey[800] : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  title: Text(
                    'Version',
                    style: TextStyle(
                      color: _isDarkTheme ? Colors.white : Colors.black,
                    ),
                  ),
                  trailing: Text(
                    '1.0.0',
                    style: TextStyle(
                      color: _isDarkTheme ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}