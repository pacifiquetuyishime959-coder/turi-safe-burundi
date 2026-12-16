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
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '2. Hitamwo intara n’umutumba wawe' : '2. Indiquer votre zone de résidence',
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _province,
              decoration: InputDecoration(
                labelText: rn ? 'Intara (Province)' : 'Province',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
              items: provinces.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
              onChanged: (v) => setState(() => _province = v ?? _province),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _hillController,
              decoration: InputDecoration(
                labelText: rn ? 'Komine / Umutumba / Karitiye' : 'Commune / Colline / Quartier',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura gukoresha porogaramu' : 'Commencer',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onCompleted(_province, _hillController.text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// NAVIGATION PRINCIPALE (5 ONGLETS)
// ============================================================================
class MainDashboardShell extends StatefulWidget {
  final bool isKirundi;
  final String province;
  final String hill;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onChangeZone;

  const MainDashboardShell({
    super.key,
    required this.isKirundi,
    required this.province,
    required this.hill,
    required this.onLanguageChanged,
    required this.onChangeZone,
  });

  @override
  State<MainDashboardShell> createState() => _MainDashboardShellState();
}

class _MainDashboardShellState extends State<MainDashboardShell> {
  int _tab = 0;

  void _selectTab(int i) => setState(() => _tab = i);

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      HomeHubScreen(
        isKirundi: rn,
        province: widget.province,
        hill: widget.hill,
        onNavigate: _selectTab,
        onChangeZone: widget.onChangeZone,
      ),
      EmergencyGuidesScreen(isKirundi: rn),
      PrepareHomeScreen(isKirundi: rn),
      ReportDangerScreen(isKirundi: rn, defaultLocation: '${widget.province} - ${widget.hill}'),
      SafePlacesAndLearnScreen(isKirundi: rn, province: widget.province),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('TURI SAFE BURUNDI', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Text(
              '📍 ${widget.province} · ${widget.hill}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF1B5E20), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: _selectTab,
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: rn ? 'Intango' : 'Accueil',
          ),
          NavigationDestination(
            icon: const Icon(Icons.warning_amber_outlined, color: Color(0xFFD32F2F)),
            selectedIcon: const Icon(Icons.warning_amber, color: Color(0xFFD32F2F)),
            label: rn ? 'Akaga' : 'Urgence',
          ),
          NavigationDestination(
            icon: const Icon(Icons.checklist_outlined),
            selectedIcon: const Icon(Icons.checklist),
            label: rn ? 'Inzu' : 'Préparer',
          ),
          NavigationDestination(
            icon: const Icon(Icons.add_a_photo_outlined),
            selectedIcon: const Icon(Icons.add_a_photo),
            label: rn ? 'Menyesha' : 'Signaler',
          ),
          NavigationDestination(
            icon: const Icon(Icons.explore_outlined),
            selectedIcon: const Icon(Icons.explore),
            label: rn ? 'Ibindi' : 'Plus',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// ÉCRAN 1 : ACCUEIL & MON RISQUE AUTOUR DE MOI
// ============================================================================
class HomeHubScreen extends StatelessWidget {
  final bool isKirundi;
  final String province;
  final String hill;
  final ValueChanged<int> onNavigate;
  final VoidCallback onChangeZone;

  const HomeHubScreen({
    super.key,
    required this.isKirundi,
    required this.province,
    required this.hill,
    required this.onNavigate,
    required this.onChangeZone,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final zoneRisk = burundiZoneRisks.firstWhere(
      (z) => z.province == province,
      orElse: () => burundiZoneRisks.first,
    );

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Carte Mon risque autour de moi
        Card(
          color: const Color(0xFFE8F5E9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF2E7D32)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.radar, color: Color(0xFF1B5E20)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        rn ? 'IVYAGO BIKIKUJE ($province)' : 'MON RISQUE AUTOUR DE MOI ($province)',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF1B5E20)),
                      ),
                    ),
                    TextButton(
                      onPressed: onChangeZone,
                      child: Text(rn ? 'Hindura' : 'Changer', style: const TextStyle(fontSize: 12)),
                    ),
                  ],
                ),
                Text(
                  '${rn ? "Umutumba" : "Colline/Quartier"} : $hill (${zoneRisk.commune})',
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                ),
                const SizedBox(height: 8),
                Text(
                  rn ? zoneRisk.mainRisksRn : zoneRisk.mainRisksFr,
                  style: const TextStyle(fontSize: 13.5, height: 1.4),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    '💡 ${rn ? zoneRisk.adviceRn : zoneRisk.adviceFr}',
                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: Color(0xFF1B5E20)),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        // Accès rapides
        _MenuCard(
          color: const Color(0xFFD32F2F),
          icon: Icons.warning_amber_rounded,
          title: rn ? 'NIBA HARI AKAGA, NKORE IKI ?' : 'QUE FAIRE EN CAS D’URGENCE ?',
          subtitle: rn
              ? 'Imyuzure, guhomvoka kw’umusozi, imvura nyinshi, ukukuka kw’isi'
              : 'Inondation, glissement de terrain, fortes pluies, érosion',
          onTap: () => onNavigate(1),
          urgent: true,
        ),
        const SizedBox(height: 10),
        _MenuCard(
          color: const Color(0xFF1B5E20),
          icon: Icons.checklist_rtl,
          title: rn ? 'PRÉPARER MA MAISON — « IMVURA IRABUYE »' : 'PRÉPARER MA MAISON — « IMVURA IRABUYE »',
          subtitle: rn
              ? 'Urutonde rw’ibikorwa 10 vyo gukingira inzu n’umuryango'
              : 'Checklist interactive avant les fortes pluies',
          onTap: () => onNavigate(2),
        ),
        const SizedBox(height: 10),
        _MenuCard(
          color: const Color(0xFFE65100),
          icon: Icons.add_a_photo,
          title: rn ? 'MENYESHA AKAGA (SIGNALER UN DANGER)' : 'SIGNALER UN DANGER EN UN CLIC',
          subtitle: rn
              ? 'Umugaga, guhomvoka kw’umusozi, ibarabara ryacitse, umuferege wazivye'
              : 'Fissure, glissement, route menacée, caniveau bouché',
          onTap: () => onNavigate(3),
        ),
        const SizedBox(height: 10),
        _MenuCard(
          color: const Color(0xFF0277BD),
          icon: Icons.safety_check,
          title: rn ? 'IBIBANZA BITEKANYE, UMURYANGO N’AMATANGAZO' : 'LIEUX SÛRS · PLAN FAMILIAL · ALERTES · QUIZ',
          subtitle: rn
              ? 'Aho guhungira, umugambi w’umuryango n’inyigisho za « Nigahe, Nitegure, Nirinde »'
              : 'Refuges vérifiés, plan familial d’urgence, alertes et leçons',
          onTap: () => onNavigate(4),
        ),
      ],
    );
  }
}

class _MenuCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool urgent;

  const _MenuCard({
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.urgent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: urgent ? 3 : 1,
      color: urgent ? const Color(0xFFFFEBEE) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: urgent ? BorderSide(color: color, width: 1.5) : BorderSide.none,
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.14),
          radius: 23,
          child: Icon(icon, color: color, size: 25),
        ),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: urgent ? color : Colors.black87),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(subtitle, style: const TextStyle(fontSize: 12.5)),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 15, color: color),
        onTap: onTap,
      ),
    );
  }
}

// ============================================================================
// ÉCRAN 2 : QUE FAIRE EN CAS D'URGENCE ? — « NIBA HARI AKAGA, NKORE IKI? »
// ============================================================================
class EmergencyGuidesScreen extends StatelessWidget {
  final bool isKirundi;
  const EmergencyGuidesScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: emergencyGuides.length,
      itemBuilder: (context, index) {
        final guide = emergencyGuides[index];
        final steps = rn ? guide.stepsRn : guide.stepsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: ExpansionTile(
            initiallyExpanded: index == 0,
            leading: const Icon(Icons.warning_amber_rounded, color: Color(0xFFD32F2F)),
            title: Text(
              rn ? guide.titleRn : guide.titleFr,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(
                    steps.length,
                    (i) => Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 11,
                            backgroundColor: const Color(0xFF1B5E20),
                            child: Text('${i + 1}', style: const TextStyle(color: Colors.white, fontSize: 11)),
                          ),
                          const SizedBox(width: 10),
                          Expanded(child: Text(steps[i], style: const TextStyle(fontSize: 13.5, height: 1.35))),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================================
// ÉCRAN 3 : PRÉPARER MA MAISON — « IMVURA IRABUYE »
// ============================================================================
class PrepareHomeScreen extends StatefulWidget {
  final bool isKirundi;
  const PrepareHomeScreen({super.key, required this.isKirundi});

  @override
  State<PrepareHomeScreen> createState() => _PrepareHomeScreenState();
}

class _PrepareHomeScreenState extends State<PrepareHomeScreen> {
  final Set<int> _checked = {0, 2, 3};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final items = rn ? checklistItemsRn : checklistItemsFr;
    final ratio = _checked.length / items.length;

    String levelText;
    Color levelColor;
    if (ratio < 0.4) {
      levelText = rn ? 'Imyiteguro ikiri hasi' : 'Préparation faible';
      levelColor = const Color(0xFFD32F2F);
    } else if (ratio < 0.8) {
      levelText = rn ? 'Imyiteguro iriko iragenda neza' : 'Préparation en cours';
      levelColor = const Color(0xFFE65100);
    } else {
      levelText = rn ? 'Imyiteguro myiza cane' : 'Préparation améliorée';
      levelColor = const Color(0xFF1B5E20);
    }

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? 'IMVURA IRABUYE — Imyiteguro y’inzu' : 'IMVURA IRABUYE — Préparer ma maison',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(levelText, style: TextStyle(fontWeight: FontWeight.bold, color: levelColor)),
                    Text('${_checked.length} / ${items.length}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: ratio,
                  minHeight: 10,
                  borderRadius: BorderRadius.circular(6),
                  color: levelColor,
                  backgroundColor: Colors.grey.shade200,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        ...List.generate(items.length, (i) {
          final isDone = _checked.contains(i);
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: isDone,
              activeColor: const Color(0xFF1B5E20),
              title: Text(
                items[i],
                style: TextStyle(
                  fontSize: 13.5,
                  decoration: isDone ? TextDecoration.lineThrough : null,
                ),
              ),
              onChanged: (val) {
                setState(() {
                  if (val == true) {
                    _checked.add(i);
                  } else {
                    _checked.remove(i);
                  }
                });
              },
            ),
          );
        }),
      ],
    );
  }
}

// ============================================================================
// ÉCRAN 4 : SIGNALER UN DANGER EN UN CLIC
// ============================================================================
class ReportDangerScreen extends StatefulWidget {
  final bool isKirundi;
  final String defaultLocation;

  const ReportDangerScreen({
    super.key,
    required this.isKirundi,
    required this.defaultLocation,
  });

  @override
  State<ReportDangerScreen> createState() => _ReportDangerScreenState();
}

class _ReportDangerScreenState extends State<ReportDangerScreen> {
  String _dangerType = 'Glissement de terrain';
  late TextEditingController _locCtrl;
  final _descCtrl = TextEditingController();
  bool _photoAttached = false;

  final List> _myReports = [
    {
      'type': 'Caniveau bouché / Risque inondation',
      'loc': 'Bujumbura Mairie - Kamenge',
      'status': 'En cours de vérification',
      'date': 'Aujourd’hui · 08:30',
    },
  ];

  @override
  void initState() {
    super.initState();
    _locCtrl = TextEditingController(text: widget.defaultLocation);
  }

  @override
  void dispose() {
    _locCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final types = [
      'Fissure importante dans le sol',
      'Glissement de terrain',
      'Ravin qui s’agrandit',
      'Route endommagée ou menacée',
      'Rivière dont le niveau monte dangereusement',
      'Caniveau bouché pouvant provoquer des inondations',
      'Maison ou infrastructure menacée',
      'Zone d’érosion importante',
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Menyesha akaga ubonye' : 'Signaler un danger en un clic',
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _dangerType,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’akaga' : 'Type de danger',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: types.map((t) => DropdownMenuItem(value: t, child: Text(t, style: const TextStyle(fontSize: 13.5)))).toList(),
          onChanged: (v) => setState(() => _dangerType = v ?? _dangerType),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _locCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Ikibanza / GPS / Umutumba' : 'Localisation précise / Colline',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _descCtrl,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro bigufi' : 'Description courte de la situation',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          icon: Icon(_photoAttached ? Icons.check_circle : Icons.camera_alt, color: const Color(0xFF1B5E20)),
          label: Text(
            _photoAttached
                ? (rn ? 'Ifoto yashizweko ✓' : 'Photo jointe au signalement ✓')
                : (rn ? 'Fata ifoto y’aho hantu' : 'Ajouter une photo du danger'),
          ),
          onPressed: () => setState(() => _photoAttached = !_photoAttached),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFE65100),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.send),
          label: Text(rn ? 'Rungika ubutumwa bw’akaga' : 'Envoyer le signalement'),
          onPressed: () {
            if (_locCtrl.text.trim().isEmpty) return;
            setState(() {
              _myReports.insert(0, {
                'type': _dangerType,
                'loc': _locCtrl.text.trim(),
                'status': 'Signalement envoyé — en attente de vérification',
                'date': 'À l’instant',
              });
              _descCtrl.clear();
              _photoAttached = false;
            });
          },
        ),
        const SizedBox(height: 20),
        Text(
          rn ? 'Ivyo namenyesheje & Aho bigeze' : 'Suivi de mes signalements',
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        ..._myReports.map(
          (r) => Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const Icon(Icons.report_problem, color: Color(0xFFE65100)),
              title: Text(r['type']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              subtitle: Text('📍 ${r['loc']}\n🕒 ${r['date']} · ${r['status']}'),
              isThreeLine: true,
            ),
          ),
        ),
      ],
    );
  }
}

// ============================================================================
// ÉCRAN 5 : LIEUX SÛRS, PLAN FAMILIAL, ALERTES & ACADÉMIE QUIZ
// ============================================================================
class SafePlacesAndLearnScreen extends StatefulWidget {
  final bool isKirundi;
  final String province;

  const SafePlacesAndLearnScreen({
    super.key,
    required this.isKirundi,
    required this.province,
  });

  @override
  State<SafePlacesAndLearnScreen> createState() => _SafePlacesAndLearnScreenState();
}

class _SafePlacesAndLearnScreenState extends State<SafePlacesAndLearnScreen> {
  final _meetingPointCtrl = TextEditingController(text: 'École / Terrain haut du quartier');
  final _emergencyContactCtrl = TextEditingController(text: '+257 79 00 00 00');
  final _vulnerableCtrl = TextEditingController(text: '2 enfants, 1 personne âgée');
  int _quizIdx = 0;
  int? _chosenAnswer;

  @override
  void dispose() {
    _meetingPointCtrl.dispose();
    _emergencyContactCtrl.dispose();
    _vulnerableCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final q = safetyQuizzes[_quizIdx];

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              isScrollable: true,
              labelColor: const Color(0xFF1B5E20),
              indicatorColor: const Color(0xFF1B5E20),
              tabs: [
                Tab(text: rn ? 'Aho guhungira' : 'Lieux sûrs'),
                Tab(text: rn ? 'Umuryango' : 'Plan familial'),
                Tab(text: rn ? 'Amatangazo' : 'Alertes'),
                Tab(text: rn ? 'Kwiga (Quiz)' : 'Apprendre'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              children: [
                // 1. Lieux sûrs vérifiés
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: verifiedSafePlaces.length,
                  itemBuilder: (context, idx) {
                    final sp = verifiedSafePlaces[idx];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(rn ? sp.typeRn : sp.typeFr,
                                style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                            const SizedBox(height: 4),
                            Text(rn ? sp.nameRn : sp.nameFr, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text('📍 ${sp.province} · ${rn ? sp.locationRn : sp.locationFr}', style: const TextStyle(fontSize: 13)),
                            Text('ℹ️ ${rn ? sp.accessInfoRn : sp.accessInfoFr}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Text('☎ ${sp.phone}', style: const TextStyle(fontWeight: FontWeight.bold)),
                                const Spacer(),
                                TextButton(
                                  onPressed: () {
                                    Clipboard.setData(ClipboardData(text: sp.phone));
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${sp.phone} copié')));
                                  },
                                  child: Text(rn ? 'Koporora' : 'Copier'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                // 2. Mon plan familial d'urgence
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      rn ? 'Umugambi w’umuryango wanje (ubitswe kuri terefone)' : 'Mon plan familial d’urgence (hors-ligne)',
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _meetingPointCtrl,
                      decoration: InputDecoration(
                        labelText: rn ? 'Ikibanza c’uguhuriramwo' : 'Lieu de rassemblement familial sûr',
                        border: const OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _emergencyContactCtrl,
                      decoration: InputDecoration(
                        labelText: rn ? 'Inomero y’umuntu yizewe' : 'Contact d’urgence de confiance',
                        border: const OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _vulnerableCtrl,
                      decoration: InputDecoration(
                        labelText: rn ? 'Abakeneye gufashwa imbere y’abandi' : 'Personnes nécessitant une aide particulière',
                        border: const OutlineInputBorder(),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 14),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white),
                      icon: const Icon(Icons.save),
                      label: Text(rn ? 'Bika umugambi w’umuryango' : 'Enregistrer sur mon téléphone'),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(rn ? 'Umugambi w’umuryango wabitswe ✓' : 'Plan familial enregistré hors-ligne ✓'),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                // 3. Alertes de ma colline
                ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: hillAlerts.length,
                  itemBuilder: (context, idx) {
                    final a = hillAlerts[idx];
                    final cons = rn ? a.instructionsRn : a.instructionsFr;
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(rn ? a.titleRn : a.titleFr,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFFD32F2F))),
                            const SizedBox(height: 4),
                            Text('📍 ${a.zone} · ${a.date}', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                            const SizedBox(height: 8),
                            ...cons.map((c) => Padding(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  child: Text('• $c', style: const TextStyle(fontSize: 13.5)),
                                )),
                            const SizedBox(height: 6),
                            Text('Source : ${a.source}',
                                style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: Color(0xFF1B5E20))),
                          ],
                        ),
                      ),
                    );
                  },
                ),

                // 4. Académie NIGAHE, NITEGURE, NIRINDE
                ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Text(
                      rn ? 'NIGAHE, NITEGURE, NIRINDE — Quiz' : 'NIGAHE, NITEGURE, NIRINDE — Quiz',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20)),
                    ),
                    const SizedBox(height: 8),
                    Text(rn ? q.questionRn : q.questionFr, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ...List.generate(q.optionsFr.length, (i) {
                      final txt = rn ? q.optionsRn[i] : q.optionsFr[i];
                      Color? bg;
                      if (_chosenAnswer != null) {
                        if (i == q.correctIndex) bg = Colors.green.shade100;
                        if (i == _chosenAnswer && i != q.correctIndex) bg = Colors.red.shade100;
                      }
                      return Card(
                        color: bg,
                        child: ListTile(
                          title: Text(txt, style: const TextStyle(fontSize: 13.5)),
                          onTap: () => setState(() => _chosenAnswer = i),
                        ),
                      );
                    }),
                    if (_chosenAnswer != null) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(color: const Color(0xFFE8F5E9), borderRadius: BorderRadius.circular(10)),
                        child: Text(rn ? q.explanationRn : q.explanationFr, style: const TextStyle(fontSize: 13.5)),
                      ),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            _chosenAnswer = null;
                            _quizIdx = (_quizIdx + 1) % safetyQuizzes.length;
                          });
                        },
                        child: Text(rn ? 'Ikibazo gikurikira' : 'Question suivante'),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
