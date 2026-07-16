import 'package:flutter/material.dart';
import 'package:second_life/auth/auth_services.dart';
import '../routes/app_routes.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  final _bioController = TextEditingController(); // Added Bio controller
  final AuthService _authService = AuthService();

  String? _selectedCity; // Start null to force selection
  bool _isLoading = false;
  int _currentStep = 1; // 0=Account(done), 1=Profile(active), 2=Complete

  // Cities matching SRS exactly
  final List<String> _cities = [
    'Karachi',
    'Lahore',
    'Islamabad',
    'Rawalpindi',
    'Peshawar',
    'Quetta',
    'Hyderabad',
    'Faisalabad',
    'Multan',
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Pre-fill the name from previous screen
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null && args['name'] != null && _nameController.text.isEmpty) {
      _nameController.text = args['name'];
    }
  }

  Future<void> _onContinue() async {
    // Validation: City is strictly required by SRS
    if (_selectedCity == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select your city to continue.')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      // Assuming avatarUrl is null for now until image upload is implemented
      await _authService.updateProfile(
        city: _selectedCity!,
        bio: _bioController.text.isNotEmpty ? _bioController.text.trim() : null,
      );

      if (mounted) {
        // Navigation on success. Assuming AppRoutes.home represents the Browse Feed
        Navigator.of(context).pushReplacementNamed(
          AppRoutes.welcomeBack,
        ); // Update target route as needed
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(e.toString().replaceAll('Exception: ', '')),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3EBE1),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Back button (Optional: might want to remove if they MUST complete this)
              Padding(
                padding: const EdgeInsets.only(left: 12, top: 8),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(
                      Icons.arrow_back,
                      color: Color(0xFF2D2D2D),
                      size: 24,
                    ),
                  ),
                ),
              ),

              // Title
              const Text(
                'Profile Setup',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A1A),
                  fontFamily: 'serif',
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Complete your profile to get started',
                style: TextStyle(fontSize: 14, color: Color(0xFF8A8A8A)),
              ),
              const SizedBox(height: 28),

              // Step indicator
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildStepItem(0, 'Account'),
                    _buildStepConnector(),
                    _buildStepItem(1, 'Profile'),
                    _buildStepConnector(),
                    _buildStepItem(2, 'Complete'),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Profile photo
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFE0D8CE),
                      border: Border.all(
                        color: const Color(0xFFD5CBBF),
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white,
                        border: Border.all(
                          color: const Color(0xFFC9A96E),
                          width: 1.5,
                        ),
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        size: 18,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              const Text(
                'Add Profile photo',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF2D2D2D),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Help others recognize you', // Fixed typo
                style: TextStyle(fontSize: 13, color: Color(0xFF8A8A8A)),
              ),
              const SizedBox(height: 28),

              // Full Name field
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Full Name',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F5F0),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFE8E0D5),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _nameController,
                        readOnly: true, // Prevents editing the pre-filled name
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF2D2D2D),
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Name',
                          prefixIcon: Icon(
                            Icons.person_outline,
                            color: Color(0xFF8A8A8A),
                            size: 22,
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // City field (Required)
                    Row(
                      children: const [
                        Text(
                          'City ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2D2D2D),
                          ),
                        ),
                        Text(
                          '*',
                          style: TextStyle(color: Colors.red, fontSize: 14),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F5F0),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFE8E0D5),
                          width: 1,
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: _selectedCity,
                          hint: const Padding(
                            padding: EdgeInsets.only(left: 12.0),
                            child: Text(
                              'Select your city',
                              style: TextStyle(color: Color(0xFFB5ADA3)),
                            ),
                          ),
                          isExpanded: true,
                          icon: const Icon(
                            Icons.keyboard_arrow_down,
                            color: Color(0xFF8A8A8A),
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          borderRadius: BorderRadius.circular(14),
                          dropdownColor: const Color(0xFFF9F5F0),
                          items: _cities.map((city) {
                            return DropdownMenuItem(
                              value: city,
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.location_on_outlined,
                                    color: Color(0xFF8A8A8A),
                                    size: 22,
                                  ),
                                  const SizedBox(width: 10),
                                  Text(
                                    city,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      color: Color(0xFF2D2D2D),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setState(() => _selectedCity = val);
                            }
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Bio Field (Optional)
                    const Text(
                      'Bio (Optional)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF2D2D2D),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF9F5F0),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFE8E0D5),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: _bioController,
                        maxLength: 150, // Enforced by SRS
                        maxLines: 3,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xFF2D2D2D),
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Tell us a bit about yourself...',
                          hintStyle: TextStyle(
                            fontSize: 15,
                            color: Color(0xFFB5ADA3),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Continue button
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _onContinue,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFC9A96E),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 0,
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                'Continue',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Footer text
                    const Center(
                      child: Text(
                        'You need to complete your profile\nto access the app.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF8A8A8A),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStepItem(int step, String label) {
    bool isCompleted = step < _currentStep;
    bool isActive = step == _currentStep;

    return Column(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isCompleted ? const Color(0xFF2D2D2D) : Colors.transparent,
            border: Border.all(
              color: isCompleted
                  ? const Color(0xFF2D2D2D)
                  : isActive
                  ? const Color(0xFFC9A96E)
                  : const Color(0xFFD5CBBF),
              width: 2,
            ),
          ),
          child: isCompleted
              ? const Icon(Icons.check, color: Colors.white, size: 18)
              : null,
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            color: isCompleted || isActive
                ? const Color(0xFF2D2D2D)
                : const Color(0xFFB5ADA3),
          ),
        ),
      ],
    );
  }

  Widget _buildStepConnector() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: SizedBox(
        width: 40,
        child: Divider(color: const Color(0xFFD5CBBF), thickness: 1.5),
      ),
    );
  }
}
