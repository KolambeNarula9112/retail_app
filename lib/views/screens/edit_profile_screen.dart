import 'package:flutter/material.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/model/preference_model.dart';
import 'package:retailopedia/model/profile_model.dart';
import 'package:retailopedia/services/preference_services.dart';
import 'package:retailopedia/views/screens/notifications_screen.dart';
import 'package:retailopedia/views/widgets/custom_app_bar.dart';
import 'package:retailopedia/services/profile_service.dart';

class ProfileEditScreen extends StatefulWidget {
  const ProfileEditScreen({super.key});

  @override
  _ProfileEditScreenState createState() => _ProfileEditScreenState();
}

class _ProfileEditScreenState extends State<ProfileEditScreen> {
  ProfileModel? _profile;
  bool _isLoading = true;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _dobController;

  @override
  void initState() {
    super.initState();
    _fetchProfile();
  }

  Future<void> _fetchProfile() async {
    print("Fetching profile...");
    setState(() {
      _isLoading = true;
    });

    try {
      PreferenceModel userData = await PreferenceServices.getUserData();
      int userId = userData.id;
      ProfileService service = ProfileService();
      ProfileModel? profile = await service.fetchProfile(userId);

      if (profile != null) {
        setState(() {
          _profile = profile;
          _nameController = TextEditingController(text: profile.fullName);
          _emailController = TextEditingController(text: profile.emailId);
          _phoneNumberController =
              TextEditingController(text: profile.phoneNumber);
          _dobController = TextEditingController(text: profile.dob ?? '');
          _isLoading = false;
        });
      }
    } catch (e) {
      print("Error fetching profile: $e");
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveProfile() async {
    if (_profile == null) return;

    setState(() {
      _isLoading = true;
    });

    ProfileModel updatedProfile = ProfileModel(
      id: _profile!.id,
      fullName: _nameController.text,
      emailId: _emailController.text,
      phoneNumber: _phoneNumberController.text,
      dob: _dobController.text,
      profilePicture: _profile!.profilePicture,
    );

    ProfileService service = ProfileService();
    bool success = await service.updateProfile(updatedProfile);

    setState(() {
      _isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success
              ? 'Profile updated successfully!'
              : 'Failed to update profile.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.backgroundColor,
      appBar: CustomAppBar(
        onNotificationTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const NotificationScreen(),
            ),
          );
        },
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _profile != null
              ? _buildProfileForm(context)
              : const Center(child: Text('Failed to load profile')),
    );
  }

  Widget _buildProfileForm(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                onPressed: () => Navigator.pop(context),
              ),
              const SizedBox(width: 8),
              Text(
                'Edit Profile',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const Spacer(),
              TextButton(
                onPressed: _saveProfile,
                child: Text("Save",
                    style: Theme.of(context)
                        .textTheme
                        .displayMedium!
                        .copyWith(color: CustomColors.blue)),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 40),
                  buildFormField(context, 'Full Name', _nameController),
                  buildFormField(context, 'Email', _emailController),
                  buildFormField(
                      context, 'Phone Number', _phoneNumberController),
                  buildFormField(context, 'Date of Birth', _dobController),
                ],
              ),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Color(0xFF9E9EC2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    color: Colors.white,
                    size: 32,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

Widget buildFormField(
    BuildContext context, String label, TextEditingController controller) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: Theme.of(context)
            .textTheme
            .displayMedium!
            .copyWith(color: CustomColors.grey),
      ),
      TextField(
        controller: controller,
        decoration: const InputDecoration(
          border: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.grey),
          ),
          contentPadding: EdgeInsets.symmetric(vertical: 8),
        ),
        style: Theme.of(context).textTheme.displayMedium,
      ),
      const SizedBox(height: 16),
    ],
  );
}

Widget buildDateField(BuildContext context, String label, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: Theme.of(context)
            .textTheme
            .displayMedium!
            .copyWith(color: CustomColors.grey),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: TextField(
              controller: TextEditingController(text: value),
              decoration: const InputDecoration(
                border: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.calendar_today, color: Colors.grey),
            onPressed: () {},
          ),
        ],
      ),
      const SizedBox(height: 16),
    ],
  );
}

Widget buildPasswordField(String label, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        label,
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
        ),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: TextField(
              controller: TextEditingController(text: value),
              obscureText: true,
              obscuringCharacter: '*',
              decoration: const InputDecoration(
                border: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                enabledBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black,
              ),
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text(
              'Change Password?',
              style: TextStyle(
                color: Colors.blue,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 46),
    ],
  );
}
