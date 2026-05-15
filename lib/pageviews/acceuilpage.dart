import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

// ─── Données ─────────────────────────────────────────────────────────────────
class BiographieData {
  static const String nom = "Andrehy Mivonona";
  static const String email = "mivononaandrehy7@gmail.com";
  static const String coverUrl = "assets/images/andrehy.jpg";
  static const String photoUrl =
      "assets/images/sary1.jpg"; // ← couverture totem & profil

  static const String resume =
      "Andrehy Mivonona dia tily sampana maitso eto Madagasikara teratany Malagasy. "
      "Nanao skoto tao amin'ny FJKM Ambohimarina Faharetana ary efa mpiandraikitra "
      "tao ihany koa no sady efa beazina maitso ary mena tily.";

  static const List<Map<String, String>> etapes = [
    {
      "annee": "2018",
      "titre": "Nahaterahan'i Andrehy",
      "desc":
          "Teraka tany amin'ny faritra Analamanga, Ambatomirahavavy i Andrehy "
          "Mivonona, tamin'ny beazina LS Sampana maitso.",
    },
    {
      "annee": "2019-2022",
      "titre":
          "Niakatra sampana mena tily ary mpiandalana tao amin'ny FJKM "
          "Ambohimarina Faharetana",
      "desc":
          "Teo amin'ny faha-16 taonany no nampiakarina sampana mena rehefa hita "
          "fa tsy nety aminy intsony ny tontolon'ny zazalahy sampana maitso.",
    },
    {
      "annee": "2023-2025",
      "titre": "Lasa Mpiandraikitra Tily sampana maitso",
      "desc":
          "Voahantso ho mpiandraikitra ny vondrona tanora tily sampana maitso "
          "i Andrehy Mivonona, niarahany tamin'i Geba Miseha, Atsitsy Mavika, "
          "Talaza Mikanto, Lahazy Milanto ary i chef Tafita.",
    },
    {
      "annee": "2026",
      "titre": "Mpiandraikitra Tily Maitso",
      "desc":
          "Rehefa nifindra faritany matsiatra ambony izy dia miandraikitra ao "
          "amin'ny FJKM Antarandolo fitiavana, miaraka amin'i Hala Kanty sy "
          "Chef Tsiry.",
    },
  ];
}

// ─── Page ────────────────────────────────────────────────────────────────────
class AccueilPage extends StatefulWidget {
  const AccueilPage({super.key});
  @override
  State<AccueilPage> createState() => _AccueilPageState();
}

class _AccueilPageState extends State<AccueilPage>
    with TickerProviderStateMixin {
  bool _isDarkMode = false;
  int _selectedIndex = 0;

  late final AnimationController _fadeCtrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 500),
  );
  late final Animation<double> _fade = CurvedAnimation(
    parent: _fadeCtrl,
    curve: Curves.easeIn,
  );

  @override
  void initState() {
    super.initState();
    _fadeCtrl.forward();
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  // ── Helpers couleur ────────────────────────────────────────────────────────
  static const _green = Color(0xFF2E7D32);
  static const _darkAppBg = Color(0xFF1B2A1E);

  Color get _appBarColor => _isDarkMode ? _darkAppBg : _green;
  Color get _cardColor =>
      _isDarkMode ? const Color(0xFF1E2E20) : const Color(0xFFF1F8E9);

  // ── Email ──────────────────────────────────────────────────────────────────
  Future<void> _contacterAndrehy() async {
    final uri = Uri(
      scheme: 'mailto',
      path: BiographieData.email,
      queryParameters: {'subject': "Fifandraisana — Andrehy Mivonona"},
    );
    if (!await launchUrl(uri) && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Tsy afaka nanokatra ny email"),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // ── Dialogues ─────────────────────────────────────────────────────────────
  void _goBack() => _dialog(
    titre: "Hiverina?",
    contenu: "Tena hiverina amin'ny pejy teo aloha ve ianao?",
    btnLabel: "Eny, Hiverina",
    btnColor: _green,
    onConfirm: () => Navigator.maybePop(context),
  );

  void _showQuitterDialog() => _dialog(
    titre: "Hiala amin'ny app?",
    contenu: "Tena hiala amin'ity application ity ve ianao?",
    btnLabel: "Eny, Hiala",
    btnColor: Colors.red,
    onConfirm: () => SystemNavigator.pop(),
  );

  void _dialog({
    required String titre,
    required String contenu,
    required String btnLabel,
    required Color btnColor,
    required VoidCallback onConfirm,
  }) => showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(titre),
      content: Text(contenu),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Tsia", style: TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            onConfirm();
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: btnColor,
            foregroundColor: Colors.white,
          ),
          child: Text(btnLabel),
        ),
      ],
    ),
  );

  // ── Build ──────────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) => Theme(
    data: _isDarkMode ? _darkTheme() : _lightTheme(),
    child: Scaffold(
      appBar: _buildAppBar(),
      body: FadeTransition(opacity: _fade, child: _buildBody(_selectedIndex)),
      bottomNavigationBar: _buildBottomNav(),
    ),
  );

  // ── AppBar ─────────────────────────────────────────────────────────────────
  PreferredSizeWidget _buildAppBar() => AppBar(
    backgroundColor: _appBarColor,
    elevation: 0,
    leading: IconButton(
      icon: const Icon(Icons.arrow_back, color: Colors.white),
      tooltip: "Hiverina",
      onPressed: _goBack,
    ),
    title: const Text(
      "Bibliographie",
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 20,
        letterSpacing: 1.2,
      ),
    ),
    centerTitle: true,
    actions: [
      IconButton(
        icon: Icon(
          _isDarkMode ? Icons.wb_sunny_rounded : Icons.nightlight_round,
          color: Colors.white,
        ),
        tooltip: _isDarkMode ? "Hazavana" : "Aizina",
        onPressed: () => setState(() => _isDarkMode = !_isDarkMode),
      ),
      IconButton(
        icon: const Icon(Icons.exit_to_app, color: Colors.white),
        tooltip: "Hiala",
        onPressed: _showQuitterDialog,
      ),
    ],
  );

  // ── Routing tabs ───────────────────────────────────────────────────────────
  Widget _buildBody(int i) => switch (i) {
    0 => _tabApropos(),
    1 => _tabTotem(),
    2 => _tabProfil(),
    3 => _tabEtudes(),
    _ => _tabApropos(),
  };

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 0 — Apropos
  // ══════════════════════════════════════════════════════════════════════════
  Widget _tabApropos() => SingleChildScrollView(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Hero
        Stack(
          alignment: Alignment.bottomLeft,
          children: [
            SizedBox(
              height: 280,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    BiographieData.photoUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => _coverFallback(),
                  ),
                  _gradientOverlay(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _badge("Tily • Skotisma"),
                  const SizedBox(height: 8),
                  const Text(
                    BiographieData.nom,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      shadows: [
                        Shadow(
                          color: Colors.black45,
                          blurRadius: 6,
                          offset: Offset(1, 2),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // Résumé
        _pad(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionTitle("Momba azy"),
              const SizedBox(height: 10),
              _bodyText(BiographieData.resume),
            ],
          ),
        ),
        // Timeline
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
          child: _sectionTitle("Dingana niainany"),
        ),
        const SizedBox(height: 12),
        ..._buildTimeline(),
        // Bouton contact
        _pad(
          top: 24,
          bottom: 32,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ElevatedButton.icon(
                onPressed: _contacterAndrehy,
                icon: const Icon(Icons.email_rounded, size: 20),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    "Mifandraisa amin'i Andrehy",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.mail_outline, size: 14, color: _subColor),
                  const SizedBox(width: 6),
                  Text(
                    BiographieData.email,
                    style: TextStyle(fontSize: 12, color: _subColor),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );

  List<Widget> _buildTimeline() => BiographieData.etapes.asMap().entries.map((
    e,
  ) {
    final i = e.key;
    final etape = e.value;
    final isLast = i == BiographieData.etapes.length - 1;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 40,
              child: Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: _green,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.3),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "${i + 1}",
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: _green.withOpacity(0.35),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: _cardColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.green.withOpacity(0.18)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _pill(etape["annee"]!),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              etape["titre"]!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: _isDarkMode
                                    ? Colors.white
                                    : Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      _bodyText(etape["desc"]!, size: 13),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }).toList();

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 1 — Totem
  // ══════════════════════════════════════════════════════════════════════════
  Widget _tabTotem() => SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionTitle("Totem"),
        const SizedBox(height: 20),
        // ✅ Image sary1.jpg à la place de l'icône eco
        Center(
          child: Container(
            width: 130,
            height: 130,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _green, width: 3),
              boxShadow: [
                BoxShadow(
                  color: _green.withOpacity(0.35),
                  blurRadius: 22,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                BiographieData.coverUrl,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  color: _green,
                  child: const Icon(Icons.eco, size: 60, color: Colors.white),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        _infoCard(
          icon: Icons.forest,
          titre: "Totem: Andrehy Mivonona",
          contenu:
              "Ny totem dia maneho ny toetra sy ny fomba fiasa manokana amin'ny tily. "
              "Ny totem an'i Andrehy dia manana ny biby atao hoe fanihy(Dracula), na hoy isika hoe Chauve-souris amin'ny teny frantsay, izay tsy mitovy amin'ny RAMANAVY"
              "Mivonona dia midika fa vonona sy manana fahavononana hijoro sy hiatrika izay rehetra ho avy, na inona na inona sakana mety hitranga. Ary mpamaritoetra ilay Mivonona",
        ),
      ],
    ),
  );

  Widget _tabProfil() => SingleChildScrollView(
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Column(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: _green, width: 3),
                ),
                child: ClipOval(
                  child: Image.asset(
                    BiographieData.coverUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: _green,
                      child: const Icon(
                        Icons.person,
                        size: 60,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                BiographieData.nom,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                "Mpitarika Tily | Skotisma Malagasy",
                style: TextStyle(color: _subColor, fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(height: 28),
        _sectionTitle("Mombamomba azy"),
        const SizedBox(height: 14),
        _profileRow(Icons.cake, "Nahaterahana", "2018, Ambatomirahavavy"),
        _profileRow(
          Icons.place,
          "Toeram-ponenana",
          "Antananarivo, Madagasikara",
        ),
        _profileRow(Icons.church, "Fiangonana", "FJKM Ambohimarina Faharetana"),
        _profileRow(Icons.email, "Email", BiographieData.email),
        _profileRow(Icons.star, "Kilasy", "Mpiandraikitra Tily Maitso"),
      ],
    ),
  );

  // ══════════════════════════════════════════════════════════════════════════
  // TAB 3 — Etudes
  // ══════════════════════════════════════════════════════════════════════════
  Widget _tabEtudes() {
    const etudes = [
      [
        Icons.school,
        " 2019",
        "Bacc Série C",
        "Lycée Andoharanofotsy, Antananarivo",
      ],
      [
        Icons.military_tech,
        "2024",
        "Licence en Informatique Base de Données et Génie Logiciel",
        "CNTEMAD, Antananarivo",
      ],
      [
        Icons.workspace_premium,
        "2025",
        "Master 1 en base de données et Réseaux",
        "CNTEMAD, Antananarivo",
      ],
      [
        Icons.public,
        "2026 ",
        "Master 1 en Intelligence Artificielle (Gouvernance et Ingénierie des données )",
        "Ecole Nationale d'Informatique (Fianarantsoa)",
      ],
    ];
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle("Dingana Skotisma"),
          const SizedBox(height: 16),
          ...etudes.map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _infoCard(
                icon: e[0] as IconData,
                titre: e[3] as String,
                contenu: "${e[2]}\n${e[1]}",
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── BottomNav ──────────────────────────────────────────────────────────────
  Widget _buildBottomNav() => NavigationBar(
    selectedIndex: _selectedIndex,
    onDestinationSelected: (i) => setState(() {
      _selectedIndex = i;
      _fadeCtrl
        ..reset()
        ..forward();
    }),
    backgroundColor: _isDarkMode ? _darkAppBg : Colors.white,
    indicatorColor: _green.withOpacity(0.15),
    destinations: const [
      NavigationDestination(
        icon: Icon(Icons.info_outline),
        selectedIcon: Icon(Icons.info, color: _green),
        label: "Mombamomba",
      ),
      NavigationDestination(
        icon: Icon(Icons.eco_outlined),
        selectedIcon: Icon(Icons.eco, color: _green),
        label: "Solon'anarana",
      ),
      NavigationDestination(
        icon: Icon(Icons.person_outline),
        selectedIcon: Icon(Icons.person, color: _green),
        label: "Sary",
      ),
      NavigationDestination(
        icon: Icon(Icons.school_outlined),
        selectedIcon: Icon(Icons.school, color: _green),
        label: "Fianarana",
      ),
    ],
  );

  // ── Shared widgets ─────────────────────────────────────────────────────────
  Widget _sectionTitle(String t) => Row(
    children: [
      Container(
        width: 4,
        height: 22,
        decoration: BoxDecoration(
          color: _green,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      const SizedBox(width: 10),
      Text(
        t,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: _isDarkMode ? Colors.white : Colors.black87,
        ),
      ),
    ],
  );

  Widget _infoCard({
    required IconData icon,
    required String titre,
    required String contenu,
  }) => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: _cardColor,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.green.withOpacity(0.18)),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: _green.withOpacity(0.13),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: _green, size: 22),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titre,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: _isDarkMode ? Colors.white : Colors.black87,
                ),
              ),
              const SizedBox(height: 5),
              _bodyText(contenu, size: 13),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _profileRow(IconData icon, String label, String valeur) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      children: [
        Icon(icon, color: _green, size: 22),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 11, color: _subColor)),
            Text(
              valeur,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _isDarkMode ? Colors.white : Colors.black87,
              ),
            ),
          ],
        ),
      ],
    ),
  );

  Widget _badge(String t) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: Colors.green.withOpacity(0.85),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      t,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  Widget _pill(String t) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: _green,
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      t,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 11,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  Widget _bodyText(String t, {double size = 15}) => Text(
    t,
    style: TextStyle(
      fontSize: size,
      height: 1.6,
      color: _isDarkMode ? Colors.white70 : Colors.grey[800],
    ),
  );

  Widget _coverFallback() => Container(
    color: _green,
    child: const Icon(Icons.person, size: 120, color: Colors.white24),
  );

  Widget _gradientOverlay() => Container(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Colors.transparent, Colors.black.withOpacity(0.78)],
      ),
    ),
  );

  Widget _pad({required Widget child, double top = 20, double bottom = 0}) =>
      Padding(padding: EdgeInsets.fromLTRB(20, top, 20, bottom), child: child);

  Color get _subColor => _isDarkMode ? Colors.white54 : Colors.grey.shade500;

  // ── Thèmes ─────────────────────────────────────────────────────────────────
  ThemeData _lightTheme() => ThemeData(
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
    scaffoldBackgroundColor: const Color(0xFFF5F5F5),
    useMaterial3: true,
  );

  ThemeData _darkTheme() => ThemeData(
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.green,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF101A11),
    useMaterial3: true,
  );
}
