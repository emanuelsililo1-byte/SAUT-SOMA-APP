import 'package:flutter/material.dart';

void main() => runApp(const SautSomaApp());

const navy = Color(0xFF102A43);
const gold = Color(0xFFF4BD50);
const teal = Color(0xFF087F8C);
const pale = Color(0xFFF3F7FA);

class SautSomaApp extends StatelessWidget {
  const SautSomaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SAUT SOMA',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: pale,
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final pages = const [
    HomeScreen(),
    CallScreen(),
    SpeechScreen(),
    HistoryScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SAUT SOMA',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2)),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (i) => setState(() => selectedIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Nyumbani'),
          NavigationDestination(icon: Icon(Icons.call_outlined), label: 'Simu'),
          NavigationDestination(icon: Icon(Icons.mic_none), label: 'Sauti'),
          NavigationDestination(icon: Icon(Icons.history), label: 'Historia'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Mipangilio'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: navy,
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            children: [
              Icon(Icons.hearing_disabled, color: gold, size: 58),
              SizedBox(height: 14),
              Text('MAWASILIANO BILA VIKWAZO',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 18,
                      fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('Teknolojia inayolenga kurahisisha mawasiliano kwa watu wenye changamoto za kusikia.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, height: 1.5)),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const FeatureCard(
          icon: Icons.call,
          title: 'Mawasiliano ya simu',
          subtitle: 'Eneo la huduma ya simu.',
          note: 'Huduma ya kupiga na kupokea simu halisi bado haijaunganishwa.',
        ),
        const FeatureCard(
          icon: Icons.mic,
          title: 'Sauti kwenda maandishi',
          subtitle: 'Hotuba kutambuliwa na kuandikwa.',
          note: 'Kipengele cha speech-to-text kitaunganishwa katika hatua inayofuata.',
        ),
        const FeatureCard(
          icon: Icons.text_fields,
          title: 'Maandishi',
          subtitle: 'Eneo la kuonyesha maandishi ya mazungumzo.',
          note: 'Ujumbe wa mazungumzo bado haujaunganishwa na huduma ya simu.',
        ),
        const FeatureCard(
          icon: Icons.history,
          title: 'Historia',
          subtitle: 'Rekodi za mawasiliano.',
          note: 'Historia itafanya kazi baada ya kuunganishwa na hifadhi ya data.',
        ),
        const SizedBox(height: 12),
        const Text(
          'Toleo hili ni mwanzo wa programu (starter). Halijatekeleza simu halisi, speech-to-text ya sauti ya simu, wala end-to-end encryption.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 12, color: Colors.black54),
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.note,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE5EEF4),
          child: Icon(icon, color: navy),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(title),
            content: Text(note),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('SAWA'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CallScreen extends StatelessWidget {
  const CallScreen({super.key});

  @override
  Widget build(BuildContext context) => const InfoPage(
    icon: Icons.call,
    title: 'Mawasiliano ya simu',
    message: 'Sehemu hii itaunganishwa na mfumo wa mawasiliano. Kwa sasa haipigi wala kupokea simu.',
  );
}

class SpeechScreen extends StatelessWidget {
  const SpeechScreen({super.key});

  @override
  Widget build(BuildContext context) => const InfoPage(
    icon: Icons.mic,
    title: 'Sauti kwenda maandishi',
    message: 'Utambuzi wa sauti utaongezwa baada ya kuchagua na kuunganisha huduma ya speech-to-text.',
  );
}

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) => const InfoPage(
    icon: Icons.history,
    title: 'Historia ya mawasiliano',
    message: 'Hakuna historia iliyohifadhiwa bado.',
  );
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => const InfoPage(
    icon: Icons.settings,
    title: 'Mipangilio',
    message: 'Mipangilio ya programu itaongezwa katika hatua zinazofuata.',
  );
}

class InfoPage extends StatelessWidget {
  const InfoPage({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: teal),
            const SizedBox(height: 18),
            Text(title, style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center,
                style: const TextStyle(height: 1.5)),
          ],
        ),
      ),
    );
  }
}
