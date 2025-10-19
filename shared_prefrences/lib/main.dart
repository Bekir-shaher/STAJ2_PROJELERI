import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

// Ana Widget
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isFirstLaunch = true;
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  // SharedPreferences'ten verileri okuma
  Future<void> _loadPrefs() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _isFirstLaunch = prefs.getBool('isFirstLaunch') ?? true;
      _isDarkMode = prefs.getBool('darkMode') ?? false;
    });

    if (_isFirstLaunch) {
      // İlk kez açılıyorsa kaydet
      await prefs.setBool('isFirstLaunch', false);
    }
  }

  // Tema tercihini değiştirme ve kaydetme
  Future<void> _toggleDarkMode() async {
    final prefs = await SharedPreferences.getInstance();

    setState(() {
      _isDarkMode = !_isDarkMode;
    });

    await prefs.setBool('darkMode', _isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(title: const Text('Shared Preferences Örneği')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(_isFirstLaunch
                  ? 'Uygulamayı ilk kez açtınız!'
                  : 'Tekrar hoş geldiniz.'),
              const SizedBox(height: 20),
              Text('Tema: ${_isDarkMode ? 'Koyu' : 'Açık'}'),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _toggleDarkMode,
                child: const Text('Tema Değiştir'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
