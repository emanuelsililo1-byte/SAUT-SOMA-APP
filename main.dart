import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

void main() => runApp(const SautSomaApp());

const navy = Color(0xFF08264D);
const navy2 = Color(0xFF123B70);
const gold = Color(0xFFFFC629);
const bg = Color(0xFFF4F7FC);
const blue = Color(0xFF2F80ED);

class SautSomaApp extends StatelessWidget {
  const SautSomaApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'SAUT SOMA', debugShowCheckedModeBanner: false,
    theme: ThemeData(useMaterial3: true, scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: navy),
      appBarTheme: const AppBarTheme(backgroundColor: navy, foregroundColor: Colors.white,
        centerTitle: true, elevation: 0),
      inputDecorationTheme: InputDecorationTheme(
        filled: true, fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 17),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none))),
    home: const SplashPage(),
  );
}

class Brand extends StatelessWidget {
  final double size;
  const Brand({super.key, this.size = 32});
  @override
  Widget build(BuildContext context) => Column(children: [
    Icon(Icons.hearing, size: size * 1.45, color: gold),
    RichText(text: TextSpan(style: TextStyle(fontSize: size, fontWeight: FontWeight.w900),
      children: const [TextSpan(text: 'SAUT ', style: TextStyle(color: navy)),
        TextSpan(text: 'SOMA', style: TextStyle(color: gold))])),
    const Text('— MAWASILIANO BILA VIKWAZO —',
      style: TextStyle(color: navy, fontSize: 10, fontWeight: FontWeight.w900)),
  ]);
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: Container(
    decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter,
      end: Alignment.bottomCenter, colors: [Colors.white, Color(0xFFF6F8FC)])),
    child: SafeArea(child: Column(children: [
      const Spacer(flex: 2), const Brand(size: 34),
      const SizedBox(height: 34),
      const Padding(padding: EdgeInsets.symmetric(horizontal: 32),
        child: Text('Piga simu, soma maandishi, wasiliana kwa urahisi',
          textAlign: TextAlign.center, style: TextStyle(fontSize: 19,
            color: navy, fontWeight: FontWeight.w700))),
      const Spacer(),
      Container(height: 115, decoration: const BoxDecoration(
        color: navy, borderRadius: BorderRadius.vertical(top: Radius.circular(70))),
        child: Center(child: SizedBox(width: 220, child: FilledButton(
          style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy,
            padding: const EdgeInsets.all(16)),
          onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const LoginPage())),
          child: const Text('Anza sasa', style: TextStyle(fontWeight: FontWeight.bold)))))),
    ]))));
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final phone = TextEditingController(), password = TextEditingController();
  @override void dispose() { phone.dispose(); password.dispose(); super.dispose(); }
  void login() {
    if (phone.text.trim().isEmpty || password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Jaza namba ya simu na nywila.')));
      return;
    }
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomePage(user: phone.text.trim())));
  }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Ingia kwenye akaunti')),
    body: ListView(padding: const EdgeInsets.all(24), children: [
      const SizedBox(height: 20), const Brand(size: 29), const SizedBox(height: 35),
      TextField(controller: phone, keyboardType: TextInputType.phone,
        decoration: const InputDecoration(prefixIcon: Icon(Icons.person), hintText: 'Namba ya simu au barua pepe')),
      const SizedBox(height: 14),
      TextField(controller: password, obscureText: true,
        decoration: const InputDecoration(prefixIcon: Icon(Icons.lock), hintText: 'Nywila')),
      const SizedBox(height: 22),
      FilledButton(style: FilledButton.styleFrom(backgroundColor: navy, padding: const EdgeInsets.all(16)),
        onPressed: login, child: const Text('Ingia')),
      const Center(child: Padding(padding: EdgeInsets.all(12), child: Text('Au'))),
      FilledButton(style: FilledButton.styleFrom(backgroundColor: gold, foregroundColor: navy, padding: const EdgeInsets.all(16)),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterPage())),
        child: const Text('Sajili Akaunti')),
      TextButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Huduma ya kurejesha nywila itaongezwa.'))),
        child: const Text('Umesahau nywila?')),
    ]));
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override State<RegisterPage> createState() => _RegisterPageState();
}
class _RegisterPageState extends State<RegisterPage> {
  final name = TextEditingController(), phone = TextEditingController(), pass = TextEditingController();
  @override void dispose() { name.dispose(); phone.dispose(); pass.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Sajili Akaunti')),
    body: ListView(padding: const EdgeInsets.all(22), children: [
      TextField(controller: name, decoration: const InputDecoration(prefixIcon: Icon(Icons.person), hintText: 'Jina kamili')),
      const SizedBox(height: 13),
      TextField(controller: phone, keyboardType: TextInputType.phone,
        decoration: const InputDecoration(prefixIcon: Icon(Icons.phone), hintText: 'Namba ya simu')),
      const SizedBox(height: 13),
      TextField(controller: pass, obscureText: true,
        decoration: const InputDecoration(prefixIcon: Icon(Icons.lock), hintText: 'Nywila')),
      const SizedBox(height: 13),
      TextField(obscureText: true, decoration: const InputDecoration(prefixIcon: Icon(Icons.lock_outline), hintText: 'Thibitisha nywila')),
      const SizedBox(height: 24),
      FilledButton(style: FilledButton.styleFrom(backgroundColor: navy, padding: const EdgeInsets.all(16)),
        onPressed: () {
          if (name.text.trim().isEmpty || phone.text.trim().isEmpty || pass.text.isEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Jaza taarifa zote.'))); return;
          }
          Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => HomePage(user: name.text.trim())), (_) => false);
        }, child: const Text('Sajili')),
      const SizedBox(height: 14),
      const Text('Kwa kuendelea, unakubali Masharti na Sera ya Faragha ya SAUT SOMA.',
        textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
    ]));
}

class HomePage extends StatelessWidget {
  final String user;
  const HomePage({super.key, required this.user});
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(leading: const Icon(Icons.menu), title: RichText(text: const TextSpan(
      style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
      children: [TextSpan(text: 'SAUT ', style: TextStyle(color: Colors.white)),
        TextSpan(text: 'SOMA', style: TextStyle(color: gold))])),
      actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none))]),
    body: ListView(padding: const EdgeInsets.all(17), children: [
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(
        color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          const CircleAvatar(radius: 29, backgroundColor: Color(0xFFD8E8FF), child: Icon(Icons.person, color: navy, size: 34)),
          const SizedBox(width: 13), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [Text('Karibu, $user', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: navy)),
              const Text('Mawasiliano bila vikwazo', style: TextStyle(color: navy, fontSize: 12))]))
        ])),
      const SizedBox(height: 17),
      GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2, mainAxisSpacing: 13, crossAxisSpacing: 13, childAspectRatio: 1.05,
        children: [
          HomeTile(color: const Color(0xFF1685E8), icon: Icons.call, title: 'Piga Simu',
            subtitle: 'Anza mawasiliano', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CallPage()))),
          HomeTile(color: const Color(0xFF16B887), icon: Icons.groups, title: 'Kikundi',
            subtitle: 'Shiriki na wengine', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage()))),
          HomeTile(color: const Color(0xFF7651D8), icon: Icons.settings, title: 'Mipangilio',
            subtitle: 'Badili mipangilio', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()))),
          HomeTile(color: gold, icon: Icons.info, title: 'Kuhusu Sauti Soma',
            subtitle: 'Jifunze zaidi', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutPage()))),
        ]),
      const SizedBox(height: 18),
      Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: navy,
        borderRadius: BorderRadius.circular(18)), child: const Text('Pamoja kwa mawasiliano bora',
        textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17))),
    ]));
}

class HomeTile extends StatelessWidget {
  final Color color; final IconData icon; final String title, subtitle; final VoidCallback onTap;
  const HomeTile({super.key, required this.color, required this.icon, required this.title, required this.subtitle, required this.onTap});
  @override Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(20),
    child: Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(icon, color: Colors.white, size: 39), const SizedBox(height: 9),
        Text(title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 17)),
        Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 11)),
      ])));
}

class CallPage extends StatelessWidget {
  const CallPage({super.key});
  @override Widget build(BuildContext context) => Scaffold(
    backgroundColor: navy, appBar: AppBar(title: const Text('SAUT SOMA - Simu')),
    body: SafeArea(child: Column(children: [
      const SizedBox(height: 24), const Text('00:00:15', style: TextStyle(color: Colors.white, fontSize: 19)),
      const SizedBox(height: 32),
      const Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        PersonAvatar(name: 'Mtu A', color: blue), Icon(Icons.swap_horiz, color: Colors.white, size: 35),
        PersonAvatar(name: 'Mtu B', color: gold)]),
      const SizedBox(height: 36),
      Container(margin: const EdgeInsets.symmetric(horizontal: 20), padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
        child: const Column(children: [Row(children: [Icon(Icons.volume_up, color: navy), SizedBox(width: 8),
          Text('Maandishi ya mazungumzo:', style: TextStyle(color: navy))]),
          SizedBox(height: 12), Text('Habari yako?', style: TextStyle(fontSize: 28, color: navy, fontWeight: FontWeight.w900))])),
      const Spacer(),
      Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        CallAction(icon: Icons.mic, label: 'Nyamazisha', onTap: () {}),
        CallAction(icon: Icons.call_end, label: 'Maliza', color: Colors.red, onTap: () => Navigator.pop(context)),
        CallAction(icon: Icons.volume_up, label: 'Spika', onTap: () {}),
      ]),
      const SizedBox(height: 32),
      const Padding(padding: EdgeInsets.all(12), child: Text('Muonekano wa mfano. Simu ya moja kwa moja itaunganishwa katika hatua inayofuata.',
        textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 11))),
    ])));
}
class PersonAvatar extends StatelessWidget {
  final String name; final Color color;
  const PersonAvatar({super.key, required this.name, required this.color});
  @override Widget build(BuildContext context) => Column(children: [
    CircleAvatar(radius: 38, backgroundColor: color, child: const Icon(Icons.person, color: navy, size: 43)),
    const SizedBox(height: 8), Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))
  ]);
}
class CallAction extends StatelessWidget {
  final IconData icon; final String label; final Color color; final VoidCallback onTap;
  const CallAction({super.key, required this.icon, required this.label, this.color = navy2, required this.onTap});
  @override Widget build(BuildContext context) => InkWell(onTap: onTap, child: Column(children: [
    CircleAvatar(radius: 27, backgroundColor: color, child: Icon(icon, color: Colors.white)),
    const SizedBox(height: 7), Text(label, style: const TextStyle(color: Colors.white, fontSize: 12))
  ]));
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override State<ChatPage> createState() => _ChatPageState();
}
class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>['Habari yako?', 'Nzuri sana, na wewe we?'];
  @override void dispose() { controller.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Amina  •  Online'), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.call))]),
    body: Column(children: [
      Expanded(child: ListView(padding: const EdgeInsets.all(15), children: [
        for (int i = 0; i < messages.length; i++) Align(
          alignment: i.isEven ? Alignment.centerRight : Alignment.centerLeft,
          child: Container(margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(15),
            constraints: const BoxConstraints(maxWidth: 290),
            decoration: BoxDecoration(color: i.isEven ? const Color(0xFFD8E8FF) : Colors.white,
              borderRadius: BorderRadius.circular(17)),
            child: Text(messages[i], style: const TextStyle(fontSize: 18, color: navy))))
      ])),
      SafeArea(child: Padding(padding: const EdgeInsets.all(10), child: Row(children: [
        Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Andika ujumbe...'))),
        IconButton(onPressed: () { if (controller.text.trim().isNotEmpty) setState(() {
          messages.add(controller.text.trim()); controller.clear(); }); }, icon: const Icon(Icons.send, color: blue))
      ])))
    ]));
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Mipangilio')),
    body: ListView(children: const [
      ListTile(leading: Icon(Icons.mic, color: navy), title: Text('Lugha ya Sauti'), subtitle: Text('Kiswahili')),
      Divider(height: 1), ListTile(leading: Icon(Icons.language, color: navy), title: Text('Hali ya Mtandao'), subtitle: Text('Offline / Online')),
      Divider(height: 1), ListTile(leading: Icon(Icons.shield, color: navy), title: Text('Usalama'), subtitle: Text('End-to-End Encryption - itaunganishwa baadaye')),
      Divider(height: 1), ListTile(leading: Icon(Icons.info, color: navy), title: Text('Taarifa za App'), subtitle: Text('Toleo 1.0.0')),
    ]));
}
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Kuhusu SAUT SOMA')),
    body: ListView(padding: const EdgeInsets.all(25), children: [
      const SizedBox(height: 20), const Brand(size: 32), const SizedBox(height: 28),
      const Text('SAUT SOMA ni programu inayolenga kusaidia watu wenye changamoto ya kusikia kuwasiliana kwa kutumia maandishi yanayotokana na sauti.',
        textAlign: TextAlign.center, style: TextStyle(fontSize: 17, height: 1.5)),
      const SizedBox(height: 25),
      for (final t in ['Piga simu ndani ya app', 'Soma maandishi ya mazungumzo', 'Mawasiliano yanayozingatia faragha'])
        Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(children: [
          const Icon(Icons.check_circle, color: Colors.green), const SizedBox(width: 10), Expanded(child: Text(t))])),
    ]));
}
