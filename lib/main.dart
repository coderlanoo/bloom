import 'package:flutter/material.dart';
import 'plant_detials_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
void main() {
runApp(const BloomApp());
}

class BloomApp extends StatelessWidget {
  const BloomApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: appDarkMode,
      builder: (context, isDarkMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
          home: const HomeScreen(),
        );
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
const HomeScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: const Color(0xFFF5F0E6),
body: SafeArea(
child: Padding(
padding: const EdgeInsets.all(24),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: [
    const Text(
      'Bloom',
      style: TextStyle(
        fontSize: 36,
        color: Color(0xFF526344),
        fontWeight: FontWeight.w500,
      ),
    ),
    Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      icon: const Icon(Icons.settings_outlined, color: Color(0xFF526344)),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SettingsScreen()),
        );
      },
    ),
    IconButton(
      icon: const Icon(Icons.person_outline, color: Color(0xFF526344)),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const ProfileScreen()),
        );
      },
    ),
  ],
),
  ],
),
const SizedBox(height: 8),
const Text(
'Welcome to your little garden 🌿',
style: TextStyle(
fontSize: 16,
color: Color(0xFF777568),
),
),
const SizedBox(height: 28),
// Search bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.search, color: Color(0xFF7B846B)),
                SizedBox(width: 10),
                Text(
                  'Search plants...',
                  style: TextStyle(color: Color(0xFFAAA69B)),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          const Text(
            'Explore Plants',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: Color(0xFF526344),
            ),
          ),

          const SizedBox(height: 16),

          // Plant cards
          Expanded(
            child: ListView(
              children: [
                plantCard(
                context,
                  'Monstera',
                  'Easy to care for',
                  '🌿',
                  const Color(0xFFE5E8D9),
                ),
                const SizedBox(height: 16),
                plantCard(
                context,
                  'Peace Lily',
                  'Loves indirect light',
                  '🪴',
                  const Color(0xFFEDE4D5),
                ),
                const SizedBox(height: 16),
                plantCard(
                context,
                  'Lavender',
                  'Enjoys sunny places',
                  '💜',
                  const Color(0xFFE8DFE8),
                ),
                const SizedBox(height: 16),
Card(
  child: ListTile(
    leading: const Icon(Icons.local_florist),
    title: const Text('Share a Plant – Grow Together'),
    subtitle: const Text('Small sage plant available to give away or exchange'),
    trailing: TextButton(
      onPressed: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Contact the plant owner'),
          ),
        );
      },
      child: const Text('Contact'),
    ),
  ),
),
              ],
            ),
          ),
        ],
      ),
    ),
  ),
);
}

  Widget plantCard(
  BuildContext context,
  String name,
  String description,
  String emoji,
  Color color,
) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  final ThemeColors = Theme.of(context).colorScheme;

  return Material(
    color: isDark ? themeColors.surfaceContainerHighest : color,
    borderRadius: BorderRadius.circular(22),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PlantDetailsScreen(name: name, emoji: emoji),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            PlantPhoto(name: name, emoji: emoji, width: 68, height: 68),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: isDark
                          ? themeColors.onSurface
                          : const Color(0xFF526344),
                  
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: TextStyle(
                      color: isDark
                          ? themeColors.onSurfaceVariant
                          : const Color(0xFF777568),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
  const SizedBox(height: 6),
                    Text(
                      description,
                      style: const TextStyle(
                        color: Color(0xFF777568),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
