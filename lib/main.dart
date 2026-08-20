import 'package:flutter/material.dart';

void main() {
  runApp(const Tour());
}

class Tour extends StatelessWidget {
  const Tour({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AspenHomeScreen(),
    );
  }
}

class AspenHomeScreen extends StatefulWidget {
  const AspenHomeScreen({super.key});

  @override
  State<AspenHomeScreen> createState() => _AspenHomeScreenState();
}

class _AspenHomeScreenState extends State<AspenHomeScreen> {
  int _selectedNavIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: 100,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Text("Explore"), Text("+ Aspen , USA 🔽")],
              ),
              const SizedBox(height: 5),
              const Text(
                "Aspen",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),

              // Search Bar
              TextFormField(
                textAlignVertical: TextAlignVertical.center,
                decoration: InputDecoration(
                  hintText: "Search",
                  prefixIcon: const Icon(Icons.search),
                  prefixIconConstraints: const BoxConstraints(
                    minWidth: 40,
                    minHeight: 0,
                  ),
                  isDense: true,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12.0),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: const Color.fromARGB(255, 209, 217, 221),
                ),
              ),
              const SizedBox(height: 20),

              // Category Pills
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildCategoryChip("Location"),
                    _buildCategoryChip("Hotels"),
                    _buildCategoryChip("Foods"),
                    _buildCategoryChip("Adventures"),
                    _buildCategoryChip("Parks"),
                  ],
                ),
              ),
              const SizedBox(height: 30),

              // Popular Header
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular",
                    style: TextStyle(
                      fontSize: 22.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text("See All", style: TextStyle(color: Colors.blueAccent)),
                ],
              ),
              const SizedBox(height: 20),

              // Popular Cards
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildPlaceCard(
                      title: "Alley Palace",
                      rating: "4.1",
                      showHeart: true,
                      bgColor: Colors.teal.shade300,
                    ),
                    _buildPlaceCard(
                      title: "Coeurdes Alpes",
                      rating: "4.5",
                      showHeart: false,
                      bgColor: Colors.indigo.shade300,
                    ),
                    _buildPlaceCard(
                      title: "Coeurdes Alpes",
                      rating: "4.5",
                      showHeart: false,
                      bgColor: Colors.blueGrey.shade300,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Recommended Header
              const Text(
                "Recommended",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),

              // Recommended Cards
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildRecommendedCard(
                      duration: "4N/5D",
                      title: "Explore Aspen",
                      bgColor: Colors.blue.shade200,
                    ),
                    _buildRecommendedCard(
                      duration: "2N/3D",
                      title: "Luxurious Aspen",
                      bgColor: Colors.deepOrange.shade200,
                    ),
                    _buildRecommendedCard(
                      duration: "2N/3D",
                      title: "Luxurious Aspen",
                      bgColor: Colors.purple.shade200,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // Floating Bottom Navigation Bar
      bottomNavigationBar: Container(
        height: 65,
        margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(35),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem(icon: Icons.home_rounded, index: 0),
            _buildNavItem(icon: Icons.confirmation_number_outlined, index: 1),
            _buildNavItem(icon: Icons.favorite_border_rounded, index: 2),
            _buildNavItem(icon: Icons.person_outline_rounded, index: 3),
          ],
        ),
      ),
    );
  }

  // --- Helper Widget Methods ---

  Widget _buildCategoryChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8.0),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 218, 218, 218),
        borderRadius: BorderRadius.circular(50.0),
      ),
      width: 100,
      height: 30,
      alignment: Alignment.center,
      child: Text(label),
    );
  }

  Widget _buildPlaceCard({
    required String title,
    required String rating,
    required Color bgColor,
    bool showHeart = false,
  }) {
    return Container(
      width: 180,
      height: 220,
      margin: const EdgeInsets.only(right: 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24.0),
        child: Stack(
          children: [
            // Image ki jagah Colored Container
            Container(
              color: bgColor,
              child: const Center(
                child: Icon(Icons.landscape, size: 50, color: Colors.white54),
              ),
            ),
            Positioned(
              left: 12,
              bottom: 48,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ),
            Positioned(
              left: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 12),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
            if (showHeart)
              Positioned(
                right: 12,
                bottom: 12,
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.favorite,
                    color: Colors.red.shade400,
                    size: 14,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecommendedCard({
    required String duration,
    required String title,
    required Color bgColor,
  }) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 95,
            width: double.infinity,
            child: Stack(
              children: [
                // Image ki jagah Colored Container
                ClipRRect(
                  borderRadius: BorderRadius.circular(16.0),
                  child: Container(
                    color: bgColor,
                    child: const Center(
                      child: Icon(Icons.photo, size: 30, color: Colors.white54),
                    ),
                  ),
                ),
                Positioned(
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF3A4B4C).withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: Text(
                      duration,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required int index}) {
    final isSelected = _selectedNavIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedNavIndex = index;
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 24,
            color: isSelected ? const Color(0xFF196EEE) : Colors.grey.shade400,
          ),
          const SizedBox(height: 3),
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            height: 3,
            width: isSelected ? 12 : 0,
            decoration: BoxDecoration(
              color: const Color(0xFF196EEE),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }
}
