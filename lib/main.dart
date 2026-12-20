import 'package:flutter/material.dart';
import 'data/umurinzi_data.dart';

void main() {
  runApp(const UmurinziApp());
}

class UmurinziApp extends StatefulWidget {
  const UmurinziApp({super.key});

  @override
  State<UmurinziApp> createState() => _UmurinziAppState();
}

class _UmurinziAppState extends State<UmurinziApp> {
  bool _isKirundi = false;
  bool _entered = false;
  final Set<String> _selectedIssues = {};
  final List<UmurinziPlanItem> _planItems = initialUmurinziPlan
      .map((p) => UmurinziPlanItem(
            id: p.id,
            issueFr: p.issueFr,
            issueRn: p.issueRn,
            actionFr: p.actionFr,
            actionRn: p.actionRn,
            stepsFr: p.stepsFr,
            stepsRn: p.stepsRn,
            status: p.status,
          ))
      .toList();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Umurinzi W'Ibidukikije",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          primary: const Color(0xFF00695C),
          secondary: const Color(0xFF2E7D32),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF2F8F6),
      ),
      home: !_entered
          ? UmurinziWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: () => setState(() => _entered = true),
            )
          : UmurinziMainShell(
              isKirundi: _isKirundi,
              selectedIssues: _selectedIssues,
              planItems: _planItems,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onToggleIssue: (id) {
                setState(() {
                  if (_selectedIssues.contains(id)) {
                    _selectedIssues.remove(id);
                  } else {
                    _selectedIssues.add(id);
                  }
                });
              },
              onCycleStatus: (i) {
                setState(() {
                  _planItems[i].status = (_planItems[i].status + 1) % 3;
                });
              },
              onBackHome: () => setState(() => _entered = false),
            ),
    );
  }
}

class UmurinziWelcomeScreen extends StatelessWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onEnter;

  const UmurinziWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF004D40), Color(0xFF0277BD)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "UMURINZI W'IBIDUKIKIJE",
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? '« Buri gatonya k’amazi karafise akamaro, buri ruyi rw’isi rukeneye gukingirwa, buri mwanda urashobora kuba itunga. »'
                        : '« Chaque goutte d’eau compte, chaque sol mérite protection, chaque déchet peut devenir une ressource. »',
                    style: const TextStyle(color: Color(0xFFFFE082), fontSize: 13.5, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? 'Kwiga gufata amazi y’imvura, gukingira isi no gutandukanya imyanda y’amaplastiki.'
                        : 'Diagnostic climatique, calculateur d’eau de pluie, plan de résilience et tri des déchets plastiques.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? 'Hitamwo ururimi' : 'Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => onLanguageChanged(s.first),
            ),
            const SizedBox(height: 24),
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF00695C),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.water_drop),
                label: Text(
                  rn ? 'TANGURA UMURINZI' : 'DÉMARRER MON DIAGNOSTIC',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                ),
                onPressed: onEnter,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UmurinziMainShell extends StatefulWidget {
  final bool isKirundi;
  final Set<String> selectedIssues;
  final List<UmurinziPlanItem> planItems;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onToggleIssue;
  final ValueChanged<int> onCycleStatus;
  final VoidCallback onBackHome;

  const UmurinziMainShell({
    super.key,
    required this.isKirundi,
    required this.selectedIssues,
    required this.planItems,
    required this.onLanguageChanged,
    required this.onToggleIssue,
    required this.onCycleStatus,
    required this.onBackHome,
  });

  @override
  State<UmurinziMainShell> createState() => _UmurinziMainShellState();
}

class _UmurinziMainShellState extends State<UmurinziMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      UmurinziDiagnosticScreen(
        isKirundi: rn,
        selectedIssues: widget.selectedIssues,
        onToggleIssue: widget.onToggleIssue,
      ),
      UmurinziWaterCalcScreen(isKirundi: rn),
      UmurinziPlanScreen(
        isKirundi: rn,
        planItems: widget.planItems,
        onCycleStatus: widget.onCycleStatus,
      ),
      UmurinziWasteScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF00695C),
        foregroundColor: Colors.white,
        title: const Text("Umurinzi W'Ibidukikije", style: TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.home_outlined), onPressed: widget.onBackHome),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF00695C), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.checklist_outlined),
            selectedIcon: const Icon(Icons.checklist),
            label: rn ? 'Isuzuma' : 'Diagnostic',
          ),
          NavigationDestination(
            icon: const Icon(Icons.water_drop_outlined),
            selectedIcon: const Icon(Icons.water_drop),
            label: rn ? 'Amazi' : 'Eau',
          ),
          NavigationDestination(
            icon: const Icon(Icons.task_alt_outlined),
            selectedIcon: const Icon(Icons.task_alt),
            label: rn ? 'Integuro' : 'Plan',
          ),
          NavigationDestination(
            icon: const Icon(Icons.recycling_outlined),
            selectedIcon: const Icon(Icons.recycling),
            label: rn ? 'Amaplastiki' : 'Tri',
          ),
        ],
      ),
    );
  }
}

class UmurinziDiagnosticScreen extends StatelessWidget {
  final bool isKirundi;
  final Set<String> selectedIssues;
  final ValueChanged<String> onToggleIssue;

  const UmurinziDiagnosticScreen({
    super.key,
    required this.isKirundi,
    required this.selectedIssues,
    required this.onToggleIssue,
  });

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    final matched = umurinziIssues.where((i) => selectedIssues.contains(i.id)).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn
              ? 'ÉVALUER MA VULNÉRABILITÉ (HITAMWO INGORANE)'
              : 'ÉVALUER MA VULNÉRABILITÉ CLIMATIQUE',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 8),
        ...umurinziIssues.map((issue) {
          final isSel = selectedIssues.contains(issue.id);
          return Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: CheckboxListTile(
              value: isSel,
              activeColor: const Color(0xFF00695C),
              title: Text('${issue.icon} ${rn ? issue.labelRn : issue.labelFr}',
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              onChanged: (_) => onToggleIssue(issue.id),
            ),
          );
        }),
        const SizedBox(height: 12),
        if (matched.isNotEmpty)
          Card(
            color: const Color(0xFFE0F2F1),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    rn ? 'IVYO DUSABA KUKOZE :' : 'ACTIONS PRIORITAIRES PROPOSÉES :',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF004D40)),
                  ),
                  const SizedBox(height: 6),
                  ...matched.map((m) => Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text('• ${rn ? m.actionRn : m.actionFr}', style: const TextStyle(fontSize: 13.5)),
                      )),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Iri suzuma ni iryo kugufasha, ntirisubirira abahinga.'
                        : 'Ce diagnostic est un outil d’orientation et ne remplace pas une expertise technique.',
                    style: const TextStyle(fontSize: 11.5, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class UmurinziWaterCalcScreen extends StatefulWidget {
  final bool isKirundi;
  const UmurinziWaterCalcScreen({super.key, required this.isKirundi});

  @override
  State<UmurinziWaterCalcScreen> createState() => _UmurinziWaterCalcScreenState();
}

class _UmurinziWaterCalcScreenState extends State<UmurinziWaterCalcScreen> {
  final _areaCtrl = TextEditingController(text: '50');
  final _rainCtrl = TextEditingController(text: '20');
  double _coeff = 0.8;
  double? _result;

  @override
  void dispose() {
    _areaCtrl.dispose();
    _rainCtrl.dispose();
    super.dispose();
  }

  void _calculate() {
    final area = double.tryParse(_areaCtrl.text.replaceAll(',', '.')) ?? 0;
    final rain = double.tryParse(_rainCtrl.text.replaceAll(',', '.')) ?? 0;
    setState(() {
      _result = area * rain * _coeff;
    });
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'KUGERERANYA AMAZI Y’IMVURA ASHOBORA GUFATWA' : 'CALCULATEUR DE RÉCUPÉRATION D’EAU DE PLUIE',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF0277BD)),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _areaCtrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: rn ? 'Ubunini bw’igisenge (m²)' : 'Surface approximative du toit (m²)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _rainCtrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: rn ? 'Ingano y’imvura (mm)' : 'Précipitations estimées (mm)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<double>(
          value: _coeff,
          decoration: InputDecoration(
            labelText: rn ? 'Ubwoko bw’igisenge' : 'Coefficient de collecte (type de toiture)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
          items: [
            DropdownMenuItem(value: 0.85, child: Text(rn ? 'Amabati (0.85)' : 'Tôle / métal (0.85)')),
            DropdownMenuItem(value: 0.8, child: Text(rn ? 'Amategura (0.80)' : 'Tuiles (0.80)')),
            DropdownMenuItem(value: 0.65, child: Text(rn ? 'Ubundi bwoko (0.65)' : 'Autre surface (0.65)')),
          ],
          onChanged: (v) {
            if (v != null) setState(() => _coeff = v);
          },
        ),
        const SizedBox(height: 14),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0277BD),
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 48),
          ),
          icon: const Icon(Icons.calculate),
          label: Text(rn ? 'HARURA AMAZI' : 'ESTIMER LE VOLUME'),
          onPressed: _calculate,
        ),
        if (_result != null) ...[
          const SizedBox(height: 16),
          Card(
            color: const Color(0xFFE1F5FE),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    rn ? 'Amazi ashobora gukusanywa :' : 'Volume potentiellement récupérable :',
                    style: const TextStyle(color: Color(0xFF01579B), fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${_result!.toStringAsFixed(0)} ${rn ? 'litiro' : 'litres'}',
                    style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF0277BD)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class UmurinziPlanScreen extends StatelessWidget {
  final bool isKirundi;
  final List<UmurinziPlanItem> planItems;
  final ValueChanged<int> onCycleStatus;

  const UmurinziPlanScreen({
    super.key,
    required this.isKirundi,
    required this.planItems,
    required this.onCycleStatus,
  });

  String _statusLabel(int s, bool rn) {
    if (s == 1) return rn ? 'Biriko birakorwa' : 'En cours';
    if (s == 2) return rn ? 'Byarangiye ✓' : 'Réalisée ✓';
    return rn ? 'Gutangura' : 'À commencer';
  }

  Color _statusColor(int s) {
    if (s == 1) return const Color(0xFFF57C00);
    if (s == 2) return const Color(0xFF2E7D32);
    return Colors.blueGrey;
  }

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: planItems.length,
      itemBuilder: (context, i) {
        final p = planItems[i];
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? p.actionRn : p.actionFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text(rn ? p.issueRn : p.issueFr, style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(rn ? p.stepsRn : p.stepsFr, style: const TextStyle(fontSize: 13.5, height: 1.35)),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerRight,
                  child: ActionChip(
                    backgroundColor: _statusColor(p.status),
                    label: Text(_statusLabel(p.status, rn), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    onPressed: () => onCycleStatus(i),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class UmurinziWasteScreen extends StatelessWidget {
  final bool isKirundi;
  const UmurinziWasteScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'GUTANDUKANYA NO GUKORESHA IMYANDA' : 'TRI & ÉCONOMIE CIRCULAIRE',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5, color: Color(0xFF004D40)),
        ),
        const SizedBox(height: 10),
        ...umurinziWasteGuides.map((g) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: Text(g.icon, style: const TextStyle(fontSize: 28)),
                title: Text(rn ? g.titleRn : g.titleFr, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(rn ? g.tipRn : g.tipFr),
              ),
            )),
      ],
    );
  }
}
