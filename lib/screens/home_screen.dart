import 'package:flutter/material.dart';
import 'search_results_screen.dart';
import 'chat_screen.dart';
import 'profile_screen.dart';
import 'pick_date_time_screen.dart';
import 'notifications_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentBottomNavIndex = 0;
  int _selectedSportIndex = 0;

  final List<String> _sports = ['Football', 'Padel', 'Tennis', 'Squash'];

  final List<Map<String, String>> _venues = [
    {
      'name': 'Green Club',
      'info': '1.2 km | Padel, Tennis | 4.7',
      'price': 'From 220 EGP',
    },
    {
      'name': 'Nile Sports Hub',
      'info': '2.8 km | Football | 4.5',
      'price': 'From 220 EGP',
    },
    {
      'name': 'Maadi Courts',
      'info': '4.1 km | Padel | 4.6',
      'price': 'From 220 EGP',
    },
  ];

  void _onTabSelected(int index) {
    setState(() {
      _currentBottomNavIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F0), // Light background
      body: Column(
        children: [
          // Main Body Screens
          Expanded(
            child: IndexedStack(
              index: _currentBottomNavIndex,
              children: [
                // Index 0: Home Content
                _buildHomeContent(),

                // Index 1: Search Results Content
                SearchResultsScreen(
                  onBack: () => _onTabSelected(0),
                ),

                // Index 2: Notifications / Matches Screen
                NotificationsScreen(
                  onBack: () => _onTabSelected(0),
                ),

                // Index 3: Chat Screen
                ChatScreen(
                  onBack: () => _onTabSelected(0),
                ),

                // Index 4: Profile Screen
                ProfileScreen(
                  onContinue: () => _onTabSelected(0),
                ),
              ],
            ),
          ),

          // Bottom Navigation Bar
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(24),
                topRight: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 10,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildNavItem(0, 'Home', Icons.home),
                    _buildNavItem(1, 'Search', Icons.search),
                    _buildNavItem(2, 'Matches', Icons.sports_tennis),
                    _buildNavItem(3, 'Chat', Icons.chat),
                    _buildNavItem(4, 'Profile', Icons.person),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeContent() {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            // Header API Tag (Top right)
            const Align(
              alignment: Alignment.centerRight,
              child: Text(
                'API: GetHome',
                style: TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 8),

            // Greeting & Title
            const Text(
              'Good evening, Omar',
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF666666),
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Find your court',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 16),

            // Search Bar (Switches to Search Tab on tap)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _onTabSelected(1),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  border: Border.all(
                    color: const Color(0xFFE0E0E0),
                    width: 1,
                  ),
                ),
                child: Row(
                  children: const [
                    Icon(Icons.search, color: Color(0xFFA0A0A0)),
                    SizedBox(width: 12),
                    Text(
                      'Search venue, area or sport',
                      style: TextStyle(
                        color: Color(0xFFA0A0A0),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Sport Category Chips
            SizedBox(
              height: 38,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _sports.length,
                itemBuilder: (context, index) {
                  final isSelected = _selectedSportIndex == index;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(_sports[index]),
                      selected: isSelected,
                      selectedColor: const Color(0xFF587E23),
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFF587E23)
                            : const Color(0xFFE0E0E0),
                      ),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black87,
                        fontSize: 13,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      showCheckmark: false,
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            _selectedSportIndex = index;
                          });
                        }
                      },
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 24),

            // Next Match Section
            const Text(
              'Next match',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 12),

            // Next Match Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF587E23), // Olive Green
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Thu 5 Dec, 8:00 PM',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF0B849), // Gold pill
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'Tonight',
                          style: TextStyle(
                            color: Color(0xFF2C220E),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Padel court 2, Green Club',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '3 of 4 accepted | Pay at the venue',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Venues Near You Section
            const Text(
              'Venues near you',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E1E1E),
              ),
            ),
            const SizedBox(height: 12),

            // Venues Cards List
            ..._venues.map((venue) => _buildVenueCard(venue)),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildVenueCard(Map<String, String> venue) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) => const PickDateTimeScreen(),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFE8E8E8),
            width: 1,
          ),
        ),
      child: Row(
        children: [
          // Image Placeholder Box
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: const Color(0xFFE9F0D8), // Light olive box
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.sports_tennis,
              color: Color(0xFF587E23),
              size: 32,
            ),
          ),
          const SizedBox(width: 14),

          // Venue Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  venue['name']!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E1E1E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  venue['info']!,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF777777),
                  ),
                ),
                const SizedBox(height: 6),

                // Price Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF2F5E5),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    venue['price']!,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF587E23),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(int index, String label, IconData icon) {
    final isSelected = _currentBottomNavIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _onTabSelected(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 24,
              color: isSelected ? const Color(0xFF587E23) : const Color(0xFF888888),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                color: isSelected ? const Color(0xFF587E23) : const Color(0xFF888888),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
