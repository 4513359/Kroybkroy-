import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Control',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const HomeScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String mode = 'none';
  String code = '';

  String makeCode() {
    final r = Random();
    return (100000 + r.nextInt(900000)).toString();
  }

  @override
  Widget build(BuildContext context) {
    if (mode == 'host') {
      return Scaffold(
        appBar: AppBar(title: const Text('Host - Screen Share')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('তোমার কোড:', style: TextStyle(fontSize: 20)),
              Text(code, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 5)),
              const SizedBox(height: 20),
              const Text('এই কোডটা Controller ফোনে দাও', textAlign: TextAlign.center),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => setState(() => mode = 'none'),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }
    if (mode == 'controller') {
      return Scaffold(
        appBar: AppBar(title: const Text('Controller')),
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              TextField(
                decoration: const InputDecoration(labelText: 'Host এর কোড লিখো', border: OutlineInputBorder()),
                keyboardType: TextInputType.number,
                onChanged: (v) => code = v,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Connecting to $code...')),
                  );
                },
                child: const Text('Connect'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () => setState(() => mode = 'none'),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('My Control')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              icon: const Icon(Icons.phone_android),
              label: const Text('📱 আমি Host'),
              onPressed: () => setState(() { mode = 'host'; code = makeCode(); }),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.gamepad),
              label: const Text('🎮 আমি Controller'),
              onPressed: () => setState(() => mode = 'controller'),
            ),
          ],
        ),
      ),
    );
  }
}
