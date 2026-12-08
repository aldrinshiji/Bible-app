import 'package:flutter/material.dart';
import 'bible_reader_screen.dart';
import 'my_library_screen.dart';
import 'appearance_settings_screen.dart';

void main() {
  runApp(const BibleApp());
}

class BibleApp extends StatelessWidget {
  const BibleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bible App',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF8F5EE),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF87977A),
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const cream = Color(0xFFF8F5EE);
  static const forest = Color(0xFF34483A);
  static const sage = Color(0xFF87977A);
  static const beige = Color(0xFFEAE3D5);
  static const brown = Color(0xFF92765B);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Good evening,',
                        style: TextStyle(
                          color: brown,
                          fontSize: 15,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Welcome Home 🌿',
                        style: TextStyle(
                          color: forest,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    backgroundColor: beige,
                    radius: 25,
                    child: Icon(
                      Icons.person_outline,
                      color: forest,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Search bar
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 15,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: sage),
                    SizedBox(width: 12),
                    Text(
                      'Search a verse, topic or meaning...',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Verse heading
              const Text(
                "Today's Scripture",
                style: TextStyle(
                  color: forest,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              // Scripture card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  color: forest,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.auto_stories,
                      color: Color(0xFFD8C7A7),
                      size: 28,
                    ),
                    SizedBox(height: 18),
                    Text(
                      '"The LORD is my shepherd; I shall not want."',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 21,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'PSALM 23:1',
                      style: TextStyle(
                        color: Color(0xFFD8C7A7),
                        letterSpacing: 2,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Continue reading
              const Text(
                'Continue Reading',
                style: TextStyle(
                  color: forest,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: beige,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: Icon(
                        Icons.menu_book,
                        color: forest,
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Genesis',
                            style: TextStyle(
                              color: forest,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Chapter 1 · Continue reading',
                            style: TextStyle(
                              color: brown,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      color: forest,
                      size: 17,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Explore section
              const Text(
                'Explore the Word',
                style: TextStyle(
                  color: forest,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: featureCard(
                      Icons.manage_search,
                      'Smart Search',
                      'Find verses',
                      sage,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: featureCard(
                      Icons.calendar_month,
                      'Reading Plans',
                      'Grow daily',
                      brown,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: featureCard(
                      Icons.auto_awesome,
                      'Bible Study',
                      'Understand more',
                      brown,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyLibraryScreen(),
                          ),
                        );
                      },
                      child: featureCard(
                        Icons.favorite_border,
                        'My Library',
                        'Bookmarks & Highlights',
                        sage,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Center(
                child: Text(
                  'Grow in His Word, every day. ❤️',
                  style: TextStyle(
                    color: brown,
                    fontSize: 13,
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      // Bottom navigation
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: beige,
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BibleReaderScreen(),
              ),
            );
          }

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AppearanceSettingsScreen(),
              ),
            );
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            label: 'Bible',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  static Widget featureCard(
    IconData icon,
    String title,
    String subtitle,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              color: forest,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              color: brown,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
