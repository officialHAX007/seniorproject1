import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // =========================
      // APP BAR
      // =========================
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good evening 👋',
              style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Discover',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              // Notifications screen will be added later.
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),

      // =========================
      // HOME CONTENT
      // =========================
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // SEARCH BAR
          TextField(
            decoration: InputDecoration(
              hintText: 'Search activities...',
              hintStyle: const TextStyle(
                color: AppTheme.textSecondary,
              ),
              prefixIcon: const Icon(
                Icons.search,
                color: AppTheme.textSecondary,
              ),
              filled: true,
              fillColor: AppTheme.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: const BorderSide(
                  color: AppTheme.primary,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // =========================
          // AI RECOMMENDATION BANNER
          // =========================
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppTheme.primary,
                  AppTheme.purple,
                ],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.auto_awesome,
                  color: Colors.white,
                  size: 28,
                ),

                SizedBox(height: 12),

                Text(
                  'Recommended for You',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 7),

                Text(
                  'Personalized activities based on your interests, '
                  'location and preferences.',
                  style: TextStyle(
                    color: Colors.white70,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // =========================
          // RECOMMENDED SECTION
          // =========================
          const SectionHeader(
            title: 'Recommended for You',
            actionText: 'See all',
          ),

          const SizedBox(height: 12),

          const ActivityPreview(
            emoji: '⚽',
            title: '5-a-side Football',
            information: '1.2 km • Today, 6:00 PM',
            participants: '7 / 10 joined',
            score: '96% Match',
          ),

          const ActivityPreview(
            emoji: '📚',
            title: 'Study & Coffee',
            information: '2.1 km • Today, 5:30 PM',
            participants: '4 / 8 joined',
            score: '88% Match',
          ),

          const SizedBox(height: 20),

          // =========================
          // TRENDING SECTION
          // =========================
          const SectionHeader(
            title: 'Trending Nearby',
            actionText: 'View all',
          ),

          const SizedBox(height: 12),

          const ActivityPreview(
            emoji: '🏃',
            title: 'Evening Running Club',
            information: '3.2 km • Today, 6:30 PM',
            participants: '12 people joined',
            score: 'Trending',
          ),

          const ActivityPreview(
            emoji: '☕',
            title: 'Coffee & Chill',
            information: '1.8 km • Today, 7:00 PM',
            participants: '5 / 8 joined',
            score: 'Nearby',
          ),

          const ActivityPreview(
            emoji: '🎮',
            title: 'Gaming Night',
            information: '4.1 km • Today, 8:00 PM',
            participants: '8 / 12 joined',
            score: 'Suggested',
          ),

          const SizedBox(height: 30),
        ],
      ),

      // =========================
      // BOTTOM NAVIGATION
      // =========================
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        backgroundColor: AppTheme.card,
        indicatorColor: AppTheme.primary.withOpacity(0.25),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(
              Icons.home_rounded,
              color: AppTheme.accent,
            ),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.map_outlined),
            selectedIcon: Icon(
              Icons.map_rounded,
              color: AppTheme.accent,
            ),
            label: 'Map',
          ),
          NavigationDestination(
            icon: Icon(Icons.add_circle_outline),
            selectedIcon: Icon(
              Icons.add_circle,
              color: AppTheme.accent,
            ),
            label: 'Create',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(
              Icons.chat_bubble,
              color: AppTheme.accent,
            ),
            label: 'Chat',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(
              Icons.person,
              color: AppTheme.accent,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ======================================================
// SECTION HEADER
// ======================================================

class SectionHeader extends StatelessWidget {
  final String title;
  final String actionText;

  const SectionHeader({
    super.key,
    required this.title,
    required this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            actionText,
            style: const TextStyle(
              color: AppTheme.accent,
            ),
          ),
        ),
      ],
    );
  }
}

// ======================================================
// ACTIVITY CARD
// ======================================================

class ActivityPreview extends StatelessWidget {
  final String emoji;
  final String title;
  final String information;
  final String participants;
  final String score;

  const ActivityPreview({
    super.key,
    required this.emoji,
    required this.title,
    required this.information,
    required this.participants,
    required this.score,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppTheme.card,
      elevation: 0,
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          // Activity Detail screen will be connected later.
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // ACTIVITY ICON
              Container(
                width: 65,
                height: 65,
                decoration: BoxDecoration(
                  color: AppTheme.background,
                  borderRadius: BorderRadius.circular(18),
                ),
                alignment: Alignment.center,
                child: Text(
                  emoji,
                  style: const TextStyle(
                    fontSize: 32,
                  ),
                ),
              ),

              const SizedBox(width: 15),

              // ACTIVITY INFORMATION
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.primary.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        score,
                        style: const TextStyle(
                          color: AppTheme.accent,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 7),

                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      information,
                      style: const TextStyle(
                        color: AppTheme.textSecondary,
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        const Icon(
                          Icons.people_outline,
                          size: 14,
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          participants,
                          style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 5),

              const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}