import 'package:flutter/material.dart';

void main() {
  runApp(const MyControlApp());
}

class MyControlApp extends StatelessWidget {
  const MyControlApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Control - Own Phone',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const ModeSelectPage(),
    );
  }
}

// ১. কোন ফোন? বেছে নাও
class ModeSelectPage extends StatelessWidget {
  const ModeSelectPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Control'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('এটা কোন ফোন?', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('১ বার সেটআপ করলেই হবে, বার বার টিপা লাগবে না', textAlign: TextAlign.center),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity, height: 60,
              child: ElevatedButton(
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ControllerPage())),
                child: const Text('১. আমার হাতের ফোন - কন্ট্রোল করবো', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity, height: 60,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ControlledPage())),
                child: const Text('২. আমার আরেক ফোন - কন্ট্রোল হবে', style: TextStyle(fontSize: 16, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ২. কন্ট্রোল করবো - এই পেজ
class ControllerPage extends StatefulWidget {
  const ControllerPage({super.key});
  @override
  State<ControllerPage> createState() => _ControllerPageState();
}

class _ControllerPageState extends State<ControllerPage> {
  final codeCtrl = TextEditingController();
  String status = "কোড দাও";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Controller')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: codeCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: '৬ ডিজিটের কোড', border: OutlineInputBorder())),
            const SizedBox(height: 16),
            SizedBox(width: double.infinity, height: 50, child: ElevatedButton(onPressed: () { setState(() { status = "কানেক্ট হচ্ছে... ${codeCtrl.text}"; }); }, child: const Text('কানেক্ট করো'))),
            const SizedBox(height: 20),
            Text(status, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            const Divider(),
            const Text('কন্ট্রোল বাটন', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Wrap(spacing: 10, runSpacing: 10, children: [
              ElevatedButton(onPressed: () {}, child: const Text('🔒 লক করো')),
              ElevatedButton(onPressed: () {}, child: const Text('🔔 রিং বাজাও')),
              ElevatedButton(onPressed: () {}, child: const Text('📱 অ্যাপ লিস্ট')),
              ElevatedButton(onPressed: () {}, child: const Text('📞 কল হিস্টরি')),
              ElevatedButton(onPressed: () {}, child: const Text('📍 লোকেশন')),
              ElevatedButton(onPressed: () {}, child: const Text('📸 ক্যামেরা দেখো')),
            ]),
          ],
        ),
      ),
    );
  }
}

// ৩. কন্ট্রোল হবে - ১ বার সেটআপ
class ControlledPage extends StatefulWidget {
  const ControlledPage({super.key});
  @override
  State<ControlledPage> createState() => _ControlledPageState();
}

class _ControlledPageState extends State<ControlledPage> {
  bool acc = false, battery = false, autoStart = false, notif = false;
  bool get allDone => acc && battery && autoStart && notif;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Controlled - ১ বার সেটআপ')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(padding: const EdgeInsets.all(16), color: Colors.orange.shade100, child: const Text('তোমার কোড: 482917\nএই কোড তোমার আরেক ফোনে দাও', textAlign: TextAlign.center, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
          const SizedBox(height: 20),
          const Text('নিচের ৪টা ১ বার ON করো, তারপর আর টিপা লাগবে না:', style: TextStyle(fontSize: 16)),
          CheckboxListTile(title: const Text('১. Accessibility ON'), value: acc, onChanged: (v) => setState(() => acc = v!)),
          CheckboxListTile(title: const Text('২. Battery Optimization OFF'), value: battery, onChanged: (v) => setState(() => battery = v!)),
          CheckboxListTile(title: const Text('৩. Auto-Start ON'), value: autoStart, onChanged: (v) => setState(() => autoStart = v!)),
          CheckboxListTile(title: const Text('৪. Notification Allow'), value: notif, onChanged: (v) => setState(() => notif = v!)),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(16),
            color: allDone ? Colors.green.shade100 : Colors.grey.shade200,
            child: Text(allDone ? '✅ সেটআপ শেষ! এখন থেকে অটো চলবে। ফোন রিস্টার্ট দিলেও নিজে চালু হবে।' : '⚠️ ৪টা শেষ করলে অটো চলবে', textAlign: TextAlign.center, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 16),
          const Text('নোট: কন্ট্রোল চলার সময় উপরে নোটিফিকেশন দেখা যাবে। এটা Google এর নিয়ম, হাইড করা যাবে না।', textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
