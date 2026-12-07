import 'package:flutter/material.dart';

void main() => runApp(const ThrowballFederationApp());

class ThrowballFederationApp extends StatelessWidget {
  const ThrowballFederationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'World & Asia Throwball Federation',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFF071A33),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFD21F),
          brightness: Brightness.dark,
        ),
        fontFamily: 'Roboto',
      ),
      home: const FederationHomeScreen(),
    );
  }
}

class FederationHomeScreen extends StatefulWidget {
  const FederationHomeScreen({super.key});

  @override
  State<FederationHomeScreen> createState() => _FederationHomeScreenState();
}

class _FederationHomeScreenState extends State<FederationHomeScreen> {
  int _selectedIndex = 0;

  static const _sections = [
    'Home',
    'Matches',
    'Tournaments',
    'Teams',
    'More',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: const [
            _HomeContent(),
            _PlaceholderPage(title: 'Matches', subtitle: 'Live scores and match results will appear here.'),
            _PlaceholderPage(title: 'Tournaments', subtitle: 'Explore upcoming and ongoing competitions.'),
            _PlaceholderPage(title: 'Teams', subtitle: 'Discover registered teams and countries.'),
            const _MorePage(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF0D294B),
        indicatorColor: const Color(0xFFFFD21F).withValues(alpha: 0.18),
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.sports_volleyball_outlined), selectedIcon: Icon(Icons.sports_volleyball), label: 'Matches'),
          NavigationDestination(icon: Icon(Icons.emoji_events_outlined), selectedIcon: Icon(Icons.emoji_events), label: 'Events'),
          NavigationDestination(icon: Icon(Icons.groups_outlined), selectedIcon: Icon(Icons.groups), label: 'Teams'),
          NavigationDestination(icon: Icon(Icons.menu_rounded), selectedIcon: Icon(Icons.menu_open), label: 'More'),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF123D70), Color(0xFF071A33)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.public, color: Color(0xFF1263A8), size: 34),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('WORLD & ASIA', style: TextStyle(color: Color(0xFFFFD21F), fontSize: 13, fontWeight: FontWeight.w900, letterSpacing: 1.3)),
                          Text('THROWBALL FEDERATION', style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w900)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _showMessage(context, 'Notifications will be available when the app is connected to its services.'),
                      icon: const Icon(Icons.notifications_none_rounded, color: Colors.white),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Text('WELCOME TO THE', style: TextStyle(color: Colors.white70, letterSpacing: 2, fontSize: 12, fontWeight: FontWeight.bold)),
                const SizedBox(height: 5),
                const Text('WORLD OF\nTHROWBALL', style: TextStyle(color: Colors.white, fontSize: 34, height: 1.05, fontWeight: FontWeight.w900)),
                const SizedBox(height: 12),
                const Text('One Sport. One Federation. One World.', style: TextStyle(color: Colors.white70, fontSize: 14)),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD21F),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('FEDERATION UPDATES', style: TextStyle(color: Color(0xFF14233A), fontWeight: FontWeight.w900, fontSize: 12)),
                            SizedBox(height: 5),
                            Text('Stay connected with Throwball World!', style: TextStyle(color: Color(0xFF14233A), fontSize: 17, fontWeight: FontWeight.w800)),
                          ],
                        ),
                      ),
                      const Icon(Icons.sports_volleyball, color: Color(0xFF14233A), size: 42),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 22, 20, 30),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              const _SectionHeading(title: 'Explore the Federation', subtitle: 'Everything you need to follow the game'),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.35,
                children: [
                  _FeatureCard(icon: Icons.play_circle_outline, title: 'Live Matches', detail: 'Scores & results', color: const Color(0xFF1C8BD1), onTap: () => _showMessage(context, 'Live match centre is coming soon.')),
                  _FeatureCard(icon: Icons.emoji_events_outlined, title: 'Tournaments', detail: 'Fixtures & events', color: const Color(0xFFE0A800), onTap: () => _showMessage(context, 'Tournament information is coming soon.')),
                  _FeatureCard(icon: Icons.leaderboard_outlined, title: 'Rankings', detail: 'Team standings', color: const Color(0xFF16A085), onTap: () => _showMessage(context, 'Official rankings will appear here.')),
                  _FeatureCard(icon: Icons.groups_outlined, title: 'Teams & Players', detail: 'Federation members', color: const Color(0xFF8B70D6), onTap: () => _showMessage(context, 'Team and player directory is coming soon.')),
                  _FeatureCard(icon: Icons.newspaper_outlined, title: 'News & Updates', detail: 'Federation news', color: const Color(0xFFD65A52), onTap: () => _showMessage(context, 'Federation news is coming soon.')),
                  _FeatureCard(icon: Icons.app_registration_outlined, title: 'Registration', detail: 'Join the federation', color: const Color(0xFF2E9D65), onTap: () => _showMessage(context, 'Registration will open after the federation process is configured.')),
                ],
              ),
              const SizedBox(height: 26),
              const _SectionHeading(title: 'Coming Soon', subtitle: 'More ways to be part of the game'),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: const Color(0xFF102D50),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: Colors.white12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.notifications_active_outlined, color: Color(0xFFFFD21F), size: 30),
                    SizedBox(width: 13),
                    Expanded(child: Text('Match alerts, official announcements and tournament updates in one place.', style: TextStyle(color: Colors.white, height: 1.35))),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Center(child: Text('WORLD & ASIA THROWBALL FEDERATION', style: TextStyle(color: Colors.white38, fontSize: 10, letterSpacing: 1.1, fontWeight: FontWeight.bold))),
            ]),
          ),
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;
  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w900)),
      const SizedBox(height: 3),
      Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 12)),
    ],
  );
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String detail;
  final Color color;
  final VoidCallback onTap;
  const _FeatureCard({required this.icon, required this.title, required this.detail, required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) => Material(
    color: const Color(0xFF102D50),
    borderRadius: BorderRadius.circular(17),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 29),
            const Spacer(),
            Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
            const SizedBox(height: 3),
            Text(detail, style: const TextStyle(color: Colors.white60, fontSize: 11)),
          ],
        ),
      ),
    ),
  );
}


class _MorePage extends StatelessWidget {
  const _MorePage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('More', style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.w900)),
        const SizedBox(height: 8),
        const Text('Federation tools and information', style: TextStyle(color: Colors.white60)),
        const SizedBox(height: 22),
        _MenuTile(
          icon: Icons.admin_panel_settings_outlined,
          title: 'Admin Dashboard',
          subtitle: 'Manage federation activities',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AdminDashboardScreen()),
          ),
        ),
        _MenuTile(
          icon: Icons.person_add_alt_1,
          title: 'Player Registration',
          subtitle: 'Registration tools coming soon',
          onTap: () => _showMessage(context, 'Player registration will be connected in a future version.'),
        ),
        _MenuTile(
          icon: Icons.menu_book_outlined,
          title: 'Official Rulebook',
          subtitle: 'Read the federation rules',
          onTap: () => _showMessage(context, 'The official rulebook section is coming soon.'),
        ),
        _MenuTile(
          icon: Icons.info_outline,
          title: 'About the Federation',
          subtitle: 'Federation information',
          onTap: () => _showMessage(context, 'Federation profile details can be added by the administrator.'),
        ),
      ],
    );
  }
}

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  static const Color navy = Color(0xFF071A33);
  static const Color panel = Color(0xFF102D50);
  static const Color gold = Color(0xFFFFD21F);

  @override
  Widget build(BuildContext context) {
    final modules = <_AdminModule>[
      _AdminModule(Icons.groups_outlined, 'Teams', 'Create and review teams'),
      _AdminModule(Icons.people_alt_outlined, 'Players', 'Player directory and approvals'),
      _AdminModule(Icons.sports_volleyball_outlined, 'Matches', 'Fixtures, scores and results'),
      _AdminModule(Icons.emoji_events_outlined, 'Tournaments', 'Events and competition setup'),
      _AdminModule(Icons.leaderboard_outlined, 'Rankings', 'Standings and positions'),
      _AdminModule(Icons.public_outlined, 'Countries', 'Country federation profiles'),
      _AdminModule(Icons.newspaper_outlined, 'News', 'Announcements and updates'),
      _AdminModule(Icons.rule_outlined, 'Rules', 'Rulebook and regulations'),
    ];

    return Scaffold(
      backgroundColor: navy,
      appBar: AppBar(
        backgroundColor: const Color(0xFF123D70),
        foregroundColor: Colors.white,
        title: const Text('Admin Dashboard', style: TextStyle(fontWeight: FontWeight.w800)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF15518A), Color(0xFF102D50)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('FEDERATION CONTROL CENTRE',
                    style: TextStyle(color: gold, fontSize: 11, letterSpacing: 1.2, fontWeight: FontWeight.w900)),
                  SizedBox(height: 8),
                  Text('Welcome, Administrator',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                  SizedBox(height: 5),
                  Text('Manage the World & Asia Throwball Federation from one place.',
                    style: TextStyle(color: Colors.white70, height: 1.35)),
                ],
              ),
            ),
            const SizedBox(height: 22),
            const Text('MANAGEMENT MODULES',
              style: TextStyle(color: Colors.white, fontSize: 15, fontWeight: FontWeight.w900, letterSpacing: 1)),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: modules.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.18,
              ),
              itemBuilder: (context, index) {
                final module = modules[index];
                return Material(
                  color: panel,
                  borderRadius: BorderRadius.circular(17),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(17),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => AdminModuleScreen(
                          title: module.title,
                          description: module.description,
                          icon: module.icon,
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(module.icon, color: gold, size: 30),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(module.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
                              const SizedBox(height: 4),
                              Text(module.description, style: const TextStyle(color: Colors.white60, fontSize: 11)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF3A2F13),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: gold.withValues(alpha: 0.35)),
              ),
              child: const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline, color: gold),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Prototype dashboard: sign-in security, database storage and role permissions must be connected before using this for real federation administration.',
                      style: TextStyle(color: Colors.white70, height: 1.35, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminModule {
  final IconData icon;
  final String title;
  final String description;
  const _AdminModule(this.icon, this.title, this.description);
}

class AdminModuleScreen extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const AdminModuleScreen({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071A33),
      appBar: AppBar(
        backgroundColor: const Color(0xFF123D70),
        foregroundColor: Colors.white,
        title: Text(title),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: const Color(0xFFFFD21F), size: 58),
              const SizedBox(height: 16),
              Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text(description, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60)),
              const SizedBox(height: 18),
              const Chip(label: Text('Module structure ready – database connection pending')),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _MenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF102D50),
      margin: const EdgeInsets.only(bottom: 11),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFFFD21F), size: 28),
        title: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
        subtitle: Text(subtitle, style: const TextStyle(color: Colors.white60)),
        trailing: const Icon(Icons.chevron_right, color: Colors.white70),
        onTap: onTap,
      ),
    );
  }
}


class _PlaceholderPage extends StatelessWidget {
  final String title;
  final String subtitle;
  const _PlaceholderPage({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.sports_volleyball, color: Color(0xFFFFD21F), size: 54),
          const SizedBox(height: 14),
          Text(title, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white60, height: 1.4)),
          const SizedBox(height: 18),
          const Chip(label: Text('Coming Soon')),
        ],
      ),
    ),
  );
}

void _showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
