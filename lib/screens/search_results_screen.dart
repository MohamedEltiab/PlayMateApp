import 'package:flutter/material.dart';

class SearchResultsScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const SearchResultsScreen({super.key, this.onBack});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  bool _isListView = true;

  final List<Map<String, dynamic>> _results = [
    {
      'name': 'Green Club',
      'info': '1.2 km | Padel | 4.7',
      'slots': ['8:00', '9:00'],
    },
    {
      'name': 'Nile Sports Hub',
      'info': '2.8 km | Football | 4.5',
      'slots': ['8:00', '10:00'],
    },
    {
      'name': 'Maadi Courts',
      'info': '4.1 km | Padel | 4.6',
      'slots': ['9:00'],
    },
    {
      'name': 'Zamalek Arena',
      'info': '6.3 km | Tennis | 4.4',
      'slots': ['7:00', '8:00'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Green Gradient Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.only(top: 48, bottom: 16, left: 16, right: 16),
          decoration: const BoxDecoration(
            color: Color(0xFF587E23),
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(24),
              bottomRight: Radius.circular(24),
            ),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF3B5616),
                Color(0xFF587E23),
              ],
            ),
          ),
          child: Row(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (widget.onBack != null) {
                    widget.onBack!();
                  } else if (Navigator.of(context).canPop()) {
                    Navigator.of(context).pop();
                  }
                },
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
                ),
              ),
              const SizedBox(width: 4),
              const Text(
                'Results',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        // List / Map Toggle Selector
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            height: 44,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() {
                        _isListView = true;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: _isListView ? const Color(0xFF587E23) : Colors.transparent,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'List',
                        style: TextStyle(
                          color: _isListView ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() {
                        _isListView = false;
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: !_isListView ? const Color(0xFF587E23) : Colors.transparent,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Map',
                        style: TextStyle(
                          color: !_isListView ? Colors.white : Colors.black87,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 16),

        // Search Results View (List or Map representation)
        Expanded(
          child: _isListView
              ? ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  itemCount: _results.length,
                  itemBuilder: (context, index) {
                    final item = _results[index];
                    return _buildResultCard(item);
                  },
                )
              : _buildMapView(),
        ),
      ],
    );
  }

  Widget _buildResultCard(Map<String, dynamic> item) {
    final List<String> slots = List<String>.from(item['slots']);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8E8E8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Photo Placeholder Box
          Container(
            width: double.infinity,
            height: 90,
            decoration: const BoxDecoration(
              color: Color(0xFFE9F0D8),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: const Center(
              child: Text(
                'photo',
                style: TextStyle(
                  color: Color(0xFF88A855),
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),

          // Card Details Body
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E1E1E),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['info'],
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF777777),
                        ),
                      ),
                    ],
                  ),
                ),

                // Available Time Slots Chips
                Row(
                  children: slots
                      .map(
                        (slot) => Container(
                          margin: const EdgeInsets.only(left: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF2F5E5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            slot,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3B5616),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMapView() {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE5EFE0),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFC7DCAB)),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.map_outlined, size: 54, color: Color(0xFF587E23)),
            SizedBox(height: 12),
            Text(
              'Map View',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF3B5616),
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Interactive map view of venues near you',
              style: TextStyle(fontSize: 13, color: Color(0xFF666666)),
            ),
          ],
        ),
      ),
    );
  }
}
