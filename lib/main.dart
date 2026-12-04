import 'package:flutter/material.dart';

void main() => runApp(const SleepTrackerApp());

class SleepTrackerApp extends StatelessWidget {
  const SleepTrackerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SleepHomePage(),
    );
  }
}

class SleepHomePage extends StatelessWidget {
  const SleepHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F3FF),
      appBar: AppBar(
        title: const Text('Sleep Tracker'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Good Night!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 180),
                margin: const EdgeInsets.only(top: 30),
                padding: const EdgeInsets.fromLTRB(20, 48, 20, 20),
                decoration: BoxDecoration(color: Colors.deepPurple, borderRadius: BorderRadius.circular(20)),
                child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text("Today's Sleep", style: TextStyle(color: Colors.white70, fontSize: 18)),
                  SizedBox(height: 10),
                  Text('8hr 00mins', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                ]),
              ),
              const CircleAvatar(radius: 35, backgroundColor: Colors.white,
                child: Icon(Icons.nightlight_round, color: Colors.deepPurple, size: 40)),
            ],
          ),
          const SizedBox(height: 30),
          const Row(children: [
            Expanded(child: SleepInfoCard('Bed Time', '10:00 PM', Icons.bed)),
            SizedBox(width: 12),
            Expanded(child: SleepInfoCard('Wake Up', '6:00 AM', Icons.alarm)),
          ]),
          const SizedBox(height: 30),
          const Text('Weekly Goal', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
            child: const Column(children: [
              LinearProgressIndicator(value: 0.8, minHeight: 10),
              SizedBox(height: 10),
              Text('80% of your weekly goal achieved'),
            ]),
          ),
        ],
      ),
    );
  }
}

class SleepInfoCard extends StatelessWidget {
  const SleepInfoCard(this.title, this.value, this.icon, {super.key});
  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(children: [
        Icon(icon, color: Colors.deepPurple, size: 30),
        const SizedBox(height: 10),
        Text(title, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 5),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
      ]),
    );
  }
}
