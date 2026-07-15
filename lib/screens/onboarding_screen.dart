import 'package:flutter/material.dart';
import '../routes/app_routes.dart';
import '../themes/app_theme.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      title: 'Discover your\nperfect style',
      description:
          'Explore pre-loved fashion\nthat\'s unique, affordable\nand sustainable.',
      imageType: OnboardingImageType.single,
      singleImage: 'assets/images/image.png',
    ),
    OnboardingData(
      title: 'Buy  or sell\nwith ease',
      description:
          'List your item in minutes\nand connect with trusted\nfashion lovers.',
      imageType: OnboardingImageType.single,
      singleImage: 'assets/images/image copy.png',
    ),
    OnboardingData(
      title: 'Saved favourites\nand get inspired',
      description:
          'Save your favourite items,\ncreate collections and\nbuild your style mood.',
      imageType: OnboardingImageType.grid,
      gridImages: [
        'assets/images/image copy 2.png',
        'assets/images/image copy 3.png',
        'assets/images/image copy 4.png',
        'assets/images/image copy 5.png',
      ],
    ),
  ];

  void _onSkip() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.signup);
  }

  void _onGetStarted() {
    Navigator.of(context).pushReplacementNamed(AppRoutes.signup);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EBE1),
      body: SafeArea(
        child: Column(
          children: [
            // Skip button row
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    onTap: _onSkip,
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF2D2D2D),
                        fontFamily: 'serif',
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Page content
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _pages.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                itemBuilder: (context, index) {
                  return _buildPage(_pages[index]);
                },
              ),
            ),

            // Bottom section: dots + Get Started button (on last page)
            Padding(
              padding: const EdgeInsets.only(bottom: 40.0),
              child: Column(
                children: [
                  // Page indicator dots
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      _pages.length,
                      (index) => _buildDot(index),
                    ),
                  ),

                  // Get Started button (only on last page)
                  if (_currentPage == _pages.length - 1) ...[
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          onPressed: _onGetStarted,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFC9A96E),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                            elevation: 0,
                          ),
                          child: const Text(
                            'Get Started',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPage(OnboardingData data) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 12),
          // Title
          Text(
            data.title,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1A1A1A),
              height: 1.15,
              fontFamily: 'serif',
            ),
          ),
          const SizedBox(height: 14),
          // Description
          Text(
            data.description,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w400,
              color: Color(0xFF6B6B6B),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 28),
          // Image section
          Expanded(
            child: _buildImageSection(data),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildImageSection(OnboardingData data) {
    if (data.imageType == OnboardingImageType.grid) {
      return _buildGridImages(data.gridImages!);
    }

    // Single image
    return Center(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          data.singleImage!,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildGridImages(List<String> images) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFEDE5DA),
        borderRadius: BorderRadius.circular(16),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'My collection',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '12 items',
                    style: TextStyle(
                      fontSize: 13,
                      color: Color(0xFF8A8A8A),
                    ),
                  ),
                ],
              ),
              const Icon(
                Icons.bookmark,
                color: Color(0xFFC9A96E),
                size: 24,
              ),
            ],
          ),
          const SizedBox(height: 10),
          // 2x2 Grid - manually laid out for exact Figma match
          Expanded(
            child: Column(
              children: [
                // Top row
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildGridItem(images[0]),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildGridItem(images[1]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                // Bottom row
                Expanded(
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildGridItem(images[2]),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildGridItem(images[3]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGridItem(String imagePath) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        color: const Color(0xFFF5EFE6),
        child: Image.asset(
          imagePath,
          fit: BoxFit.cover,
          width: double.infinity,
          height: double.infinity,
        ),
      ),
    );
  }

  Widget _buildDot(int index) {
    bool isActive = _currentPage == index;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: isActive ? 10 : 8,
      height: isActive ? 10 : 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFC9A96E) : const Color(0xFFD5CBBF),
        shape: BoxShape.circle,
      ),
    );
  }
}

enum OnboardingImageType { single, grid }

class OnboardingData {
  final String title;
  final String description;
  final OnboardingImageType imageType;
  final String? singleImage;
  final List<String>? gridImages;

  OnboardingData({
    required this.title,
    required this.description,
    required this.imageType,
    this.singleImage,
    this.gridImages,
  });
}
