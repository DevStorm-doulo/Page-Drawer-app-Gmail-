import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gmail Clone',
      theme: ThemeData(
        primarySwatch: Colors.red,
        useMaterial3: false,
        scaffoldBackgroundColor: const Color(0xFF1E1E1E),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E1E1E),
          foregroundColor: Colors.white,
        ),
      ),
      home: const GmailHomePage(),
    );
  }
}

class GmailHomePage extends StatelessWidget {
  const GmailHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Boîte de réception'),
        backgroundColor: const Color(0xFF1E1E1E),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () {},
          ),
        ],
      ),
      drawer: const GmailDrawer(),
      body: const Center(
        child: Text('Contenu principal de Gmail', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class GmailDrawer extends StatelessWidget {
  const GmailDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        color: const Color(0xFF1E1E1E),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            _buildHeader(),
            _buildDividerAfterHeader(),
            _buildSection1(),
            _buildDivider(),
            _buildSection2(),
            _buildDivider(),
            _buildSection3(),
            _buildDivider(),
            _buildSection4(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      color: const Color(0xFF1E1E1E),
      padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 16),
      child: Row(
        children: [
          _buildGmailLogo(),
          const SizedBox(width: 8),
          const Text(
            'Gmail',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGmailLogo() {
    return CustomPaint(
      size: const Size(20, 20),
      painter: GmailLogoPainter(),
    );
  }

  Widget _buildDividerAfterHeader() {
    return Divider(
      color: const Color(0xFF3E3E3E),
      thickness: 1,
    );
  }

  Widget _buildIcon(IconData icon) {
    return SizedBox(
      width: 24,
      height: 24,
      child: Icon(
        icon,
        color: Color(0xFFE0E0E0),
        size: 24,
      ),
    );
  }

  Widget _buildUnreadBadge(String count) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Text(
        count,
        style: const TextStyle(
          color: Color(0xFFE0E0E0),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSection1() {
    final items = [
      {
        'icon': Icons.inbox_outlined,
        'label': 'Toutes les boites de reception',
        'unread': '99+',
      },
      {
        'icon': Icons.star_outline,
        'label': 'Principale',
        'unread': '99+',
      },
      {
        'icon': Icons.people_outline,
        'label': 'Reseaux sociaux',
        'unread': null,
      },
      {
        'icon': Icons.local_offer_outlined,
        'label': 'Promotions',
        'unread': null,
      },
      {
        'icon': Icons.notifications_none,
        'label': 'Notifications',
        'unread': null,
      },
    ];

    return Column(
      children: items.map((item) {
        return ListTile(
          contentPadding: const EdgeInsets.only(left: 24, right: 16),
          leading: _buildIcon(item['icon'] as IconData),
          title: Text(
            item['label'] as String,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          trailing: item['unread'] != null
              ? _buildUnreadBadge(item['unread'] as String)
              : null,
          onTap: () {},
        );
      }).toList(),
    );
  }

  Widget _buildSection2() {
    final items = [
      {
        'icon': Icons.label_outlined,
        'label': 'Favoris',
        'unread': null,
      },
      {
        'icon': Icons.schedule_outlined,
        'label': 'En attente',
        'unread': null,
      },
      {
        'icon': Icons.label_important_outlined,
        'label': 'Important',
        'unread': '6',
      },
      {
        'icon': Icons.shopping_bag_outlined,
        'label': 'Achats',
        'unread': null,
      },
      {
        'icon': Icons.send_outlined,
        'label': 'Envoyes',
        'unread': null,
      },
      {
        'icon': Icons.access_time_outlined,
        'label': 'Envois programmes',
        'unread': null,
      },
      {
        'icon': Icons.outbox_outlined,
        'label': 'Boite d\'envoi',
        'unread': null,
      },
      {
        'icon': Icons.description_outlined,
        'label': 'Brouillons',
        'unread': '3',
      },
      {
        'icon': Icons.all_inbox_outlined,
        'label': 'Tous les messages',
        'unread': null,
      },
      {
        'icon': Icons.error_outlined,
        'label': 'Spam',
        'unread': null,
      },
      {
        'icon': Icons.delete_outline,
        'label': 'Corbeille',
        'unread': null,
      },
      {
        'icon': Icons.person_add_outlined,
        'label': 'Gerer les abonnements',
        'unread': null,
      },
    ];

    return Column(
      children: items.map((item) {
        return ListTile(
          contentPadding: const EdgeInsets.only(left: 24, right: 16),
          leading: _buildIcon(item['icon'] as IconData),
          title: Text(
            item['label'] as String,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          trailing: item['unread'] != null
              ? _buildUnreadBadge(item['unread'] as String)
              : null,
          onTap: () {},
        );
      }).toList(),
    );
  }

  Widget _buildSection3() {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 24, right: 16),
      leading: _buildIcon(Icons.add_circle_outline),
      title: const Text(
        'Creer',
        style: TextStyle(
          fontSize: 14,
          color: Colors.white,
        ),
      ),
      onTap: () {},
    );
  }

  Widget _buildSection4() {
    final items = [
      {
        'icon': Icons.settings_outlined,
        'label': 'Parametres',
        'unread': null,
      },
      {
        'icon': Icons.rate_review_outlined,
        'label': 'Votre avis',
        'unread': null,
      },
      {
        'icon': Icons.help_outline,
        'label': 'Aide',
        'unread': null,
      },
    ];

    return Column(
      children: items.map((item) {
        return ListTile(
          contentPadding: const EdgeInsets.only(left: 24, right: 16),
          leading: _buildIcon(item['icon'] as IconData),
          title: Text(
            item['label'] as String,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.white,
            ),
          ),
          onTap: () {},
        );
      }).toList(),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.only(left: 60, top: 8, bottom: 8),
      child: Divider(
        color: const Color(0xFF3E3E3E),
        thickness: 1,
      ),
    );
  }
}

class GmailLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    final path = Path();
    
    // Left bar of M
    path.moveTo(0, size.height);
    path.lineTo(size.width * 0.3, size.height);
    path.lineTo(size.width * 0.3, size.height * 0.33);
    path.lineTo(0, 0);
    path.close();
    
    // Draw left bar with gradient
    canvas.save();
    canvas.clipPath(path);
    final leftGradient = LinearGradient(
      colors: [
        const Color(0xFF4285F4), // Blue at bottom
        const Color(0xFFEA4335), // Red at top
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
    paint.shader = leftGradient.createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(path, paint);
    canvas.restore();
    
    // Right bar of M
    final path2 = Path();
    path2.moveTo(size.width, size.height);
    path2.lineTo(size.width * 0.7, size.height);
    path2.lineTo(size.width * 0.7, size.height * 0.33);
    path2.lineTo(size.width, 0);
    path2.close();
    
    // Draw right bar with gradient
    canvas.save();
    canvas.clipPath(path2);
    final rightGradient = LinearGradient(
      colors: [
        const Color(0xFFFFBA01), // Yellow at top
        const Color(0xFF34A853), // Green at bottom
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
    paint.shader = rightGradient.createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(path2, paint);
    canvas.restore();
    
    // Middle of M (V shape)
    final path3 = Path();
    path3.moveTo(size.width * 0.3, size.height * 0.33);
    path3.lineTo(size.width * 0.5, size.height * 0.7);
    path3.lineTo(size.width * 0.7, size.height * 0.33);
    path3.close();
    
    // Draw middle with orange
    paint.shader = null;
    paint.color = const Color(0xFFFFBA01);
    canvas.drawPath(path3, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
