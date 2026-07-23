import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:second_life/auth/auth_services.dart';
import '../routes/app_routes.dart';

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key});

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final AuthService _authService = AuthService();

  String? _selectedCity;
  bool _isLoading = false;
  int _currentStep = 1;

  // New State Variable for Image
  File? _imageFile;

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
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    if (args != null && args['name'] != null && _nameController.text.isEmpty) {
      _nameController.text = args['name'];
    }
  }

  // --- IMAGE PICKER LOGIC ---
  Future<void> _pickImage() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70, // Compresses the image to save bandwidth
      );

      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to pick image from gallery.')),
      );
    }
  }

  // --- SUBMIT LOGIC ---
  Future<void> _onContinue() async {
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
      String? avatarUrl;

      // 1. Agar user ne image select ki hai, toh pehle Supabase Storage par upload karein
      if (_imageFile != null) {
        final userId = Supabase.instance.client.auth.currentUser!.id;
        final fileExtension = _imageFile!.path.split('.').last;
        final storagePath = '$userId/profile.$fileExtension';

        // Upload to 'avatars' bucket (Upsert will overwrite if profile pic already exists)
        await Supabase.instance.client.storage
            .from('avatars')
            .upload(
              storagePath,
              _imageFile!,
              fileOptions: const FileOptions(upsert: true),
            );

        // Upload ke baad public URL get karein
        avatarUrl = Supabase.instance.client.storage
            .from('avatars')
            .getPublicUrl(storagePath);
      }

      // 2. Database mein profile data update karein (including image URL)
      await _authService.updateProfile(
        name: _nameController.text.trim(),
        city: _selectedCity!,
        bio: _bioController.text.isNotEmpty ? _bioController.text.trim() : null,
        avatarUrl: avatarUrl,
      );

      if (mounted) {
        Navigator.of(context).pushReplacementNamed(AppRoutes.welcomeBack);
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

              // --- UPDATED PROFILE PHOTO WIDGET ---
              GestureDetector(
                onTap: _pickImage,
                child: Stack(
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
                        // Display picked image if available
                        image: _imageFile != null
                            ? DecorationImage(
                                image: FileImage(_imageFile!),
                                fit: BoxFit.cover,
                              )
                            : null,
                      ),
                      // Only show the person icon if no image is selected
                      child: _imageFile == null
                          ? const Icon(
                              Icons.person,
                              size: 60,
                              color: Color(0xFF2D2D2D),
                            )
                          : null,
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
                'Help others recognize you',
                style: TextStyle(fontSize: 13, color: Color(0xFF8A8A8A)),
              ),
              const SizedBox(height: 28),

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
                        readOnly: true,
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
                        maxLength: 150,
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
        child: const Divider(color: Color(0xFFD5CBBF), thickness: 1.5),
      ),
    );
  }
}
