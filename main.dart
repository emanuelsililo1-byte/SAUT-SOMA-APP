import 'package:flutter/material.dart';

void main() => runApp(const SautSomaApp());

class SautSomaApp extends StatelessWidget {
  const SautSomaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF102A43);
    const gold = Color(0xFFF4BD50);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SAUT SOMA',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: navy),
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selected = 0;
  static const navy = Color(0xFF102A43);
  static const gold = Color(0xFFF4BD50);

  @override
  Widget build(BuildContext context) {
    final pages = [
      _home(),
      _info('Historia', 'Historia za mawasiliano itaonekana hapa.'),
      _info('Mipangilio', 'Mipangilio ya programu itaongezwa hapa.'),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        title: const Text('SAUT SOMA', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: pages[selected],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (i) => setState(() => selected = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Mwanzo'),
          NavigationDestination(icon: Icon(Icons.history), label: 'Historia'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Mipangilio'),
        ],
      ),
    );
  }

  Widget _home() => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(color: navy, borderRadius: BorderRadius.circular(20)),
        child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('MAWASILIANO BILA VIKWAZO', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
          SizedBox(height: 12),
          Text('Karibu SAUT SOMA', style: TextStyle(color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold)),
          SizedBox(height: 8),
          Text('Tunajenga daraja la mawasiliano kwa kutumia maandishi na sauti.', style: TextStyle(color: Colors.white, height: 1.4)),
        ]),
      ),
      const SizedBox(height: 22),
      const Text('Huduma', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: navy)),
      const SizedBox(height: 12),
      _service(Icons.call, 'Mawasiliano ya simu', 'Sehemu ya huduma ya simu itaandaliwa.', () => _message('Huduma ya simu bado inatengenezwa.')),
      _service(Icons.record_voice_over, 'Sauti kwenda maandishi', 'Kubadilisha sauti kuwa maandishi.', () => _message('Huduma ya kubadilisha sauti kuwa maandishi bado haijaunganishwa.')),
      _service(Icons.text_fields, 'Maandishi', 'Mawasiliano kwa maandishi.', () => _message('Huduma ya ujumbe itaongezwa katika toleo lijalo.')),
      const SizedBox(height: 18),
      const Text('Toleo la mwanzo', style: TextStyle(color: Colors.black54)),
      const Text('Hii ni hatua ya mwanzo ya muonekano wa programu. Huduma halisi za simu, speech-to-text na usimbaji fiche bado hazijaunganishwa.', style: TextStyle(height: 1.5)),
    ],
  );

  Widget _service(IconData icon, String title, String subtitle, VoidCallback action) => Card(
    margin: const EdgeInsets.only(bottom: 12),
    child: ListTile(
      leading: CircleAvatar(backgroundColor: gold.withValues(alpha: .25), child: Icon(icon, color: navy)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
      onTap: action,
    ),
  );

  Widget _info(String title, String body) => Center(
    child: Padding(padding: const EdgeInsets.all(24), child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [const Icon(Icons.accessibility_new, size: 54, color: navy), const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8), Text(body, textAlign: TextAlign.center)],
    )),
  );

  void _message(String message) => showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('SAUT SOMA'),
      content: Text(message),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Sawa'))],
    ),
  );
}
