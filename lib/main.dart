import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'data/disaster_data.dart';

void main() {
  runApp(const TuriSafeApp());
}

class TuriSafeApp extends StatefulWidget {
  const TuriSafeApp({super.key});

  @override
  State<TuriSafeApp> createState() => _TuriSafeAppState();
}

class _TuriSafeAppState extends State<TuriSafeApp> {
  bool _isKirundi = false;
  bool _onboardingDone = false;
  String _selectedProvince = 'Bujumbura Mairie';
  String _hillName = 'Rohero / Mutanga';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TURI SAFE BURUNDI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B5E20),
          primary: const Color(0xFF1B5E20),
          secondary: const Color(0xFFE65100),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F6F5),
      ),
      home: !_onboardingDone
          ? WelcomeSetupScreen(
              isKirundi: _isKirundi,
              selectedProvince: _selectedProvince,
              initialHill: _hillName,
              onLanguageChanged: (val) => setState(() => _isKirundi = val),
              onCompleted: (province, hill) {
                setState(() {
                  _selectedProvince = province;
                  _hillName = hill.trim().isEmpty ? province : hill.trim();
                  _onboardingDone = true;
                });
              },
            )
          : MainDashboardShell(
              isKirundi: _isKirundi,
              province: _selectedProvince,
              hill: _hillName,
              onLanguageChanged: (val) => setState(() => _isKirundi = val),
              onChangeZone: () => setState(() => _onboardingDone = false),
            ),
    );
  }
}

// ============================================================================
// ÉTAPE 1-3 : BIENVENUE, LANGUE & ZONE DE RÉSIDENCE
// ============================================================================
class WelcomeSetupScreen extends StatefulWidget {
  final bool isKirundi;
  final String selectedProvince;
  final String initialHill;
  final ValueChanged<bool> onLanguageChanged;
  final void Function(String province, String hill) onCompleted;

  const WelcomeSetupScreen({
    super.key,
    required this.isKirundi,
    required this.selectedProvince,
    required this.initialHill,
    required this.onLanguageChanged,
    required this.onCompleted,
  });

  @override
  State<WelcomeSetupScreen> createState() => _WelcomeSetupScreenState();
}

class _WelcomeSetupScreenState extends State<WelcomeSetupScreen> {
  late String _province;
  late TextEditingController _hillController;

  @override
  void initState() {
    super.initState();
    _province = widget.selectedProvince;
    _hillController = TextEditingController(text: widget.initialHill);
  }

  @override
  void dispose() {
    _hillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final provinces = burundiZoneRisks.map((e) => e.province).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF2E7D32)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.shield, color: Colors.white, size: 32),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'TURI SAFE BURUNDI',
                          style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Menya akaga, urinde ubuzima. »'
                        : '« Connaître le danger, protéger la vie. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Tegura umuryango wawe, menya ivyago bikikuje, uronke amatangazo kandi umenyeshe akaga.'
                        : 'Préparez votre famille, identifiez les risques locaux, recevez les alertes et signalez les dangers.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(
