import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_gradeapp/core/theme/app_colors.dart';
import 'package:my_gradeapp/models/user_profile.dart';
import 'package:my_gradeapp/providers/app_state.dart';
import 'package:my_gradeapp/services/avatar_service.dart';
import 'package:my_gradeapp/widgets/profile_avatar.dart';
import 'package:provider/provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _fullName;
  late final TextEditingController _nickName;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _address;
  late String _country;
  late String _gender;
  String? _avatarPath;
  bool _pickingImage = false;

  static const _countries = [
    'Philippines',
    'United States',
    'United Kingdom',
    'Singapore',
  ];

  static const _genders = ['Female', 'Male', 'Other', 'Prefer not to say'];

  @override
  void initState() {
    super.initState();
    final p = context.read<AppState>().profile;
    _fullName = TextEditingController(text: p.fullName);
    _nickName = TextEditingController(text: p.nickName);
    _email = TextEditingController(text: p.email);
    _phone = TextEditingController(text: p.phone);
    _address = TextEditingController(text: p.address);
    _country = p.country;
    _gender = p.gender;
    _avatarPath = p.avatarUrl;
  }

  @override
  void dispose() {
    _fullName.dispose();
    _nickName.dispose();
    _email.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _showPhotoOptions() async {
    final action = await showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from gallery'),
              onTap: () => Navigator.pop(ctx, 'gallery'),
            ),
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Take a photo'),
              onTap: () => Navigator.pop(ctx, 'camera'),
            ),
            if (_avatarPath != null)
              ListTile(
                leading: const Icon(Icons.delete_outline, color: Colors.red),
                title: const Text(
                  'Remove photo',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () => Navigator.pop(ctx, 'remove'),
              ),
          ],
        ),
      ),
    );

    if (action == null || !mounted) return;

    if (action == 'remove') {
      setState(() => _avatarPath = null);
      return;
    }

    setState(() => _pickingImage = true);
    try {
      final source =
          action == 'camera' ? ImageSource.camera : ImageSource.gallery;
      final path = await AvatarService.pickAndSave(source);
      if (path != null && mounted) {
        setState(() => _avatarPath = path);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update photo: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _pickingImage = false);
    }
  }

  Future<void> _submit() async {
    final updated = UserProfile(
      fullName: _fullName.text.trim(),
      nickName: _nickName.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
      country: _country,
      gender: _gender,
      address: _address.text.trim(),
      avatarUrl: _avatarPath,
    );
    await context.read<AppState>().updateProfile(updated);
    if (!mounted) return;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayName =
        _fullName.text.trim().isNotEmpty ? _fullName.text.trim() : 'User';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Edit profile'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  ProfileAvatar(
                    name: displayName,
                    imagePath: _avatarPath,
                    radius: 52,
                    showEditBadge: true,
                    onTap: _pickingImage ? null : _showPhotoOptions,
                  ),
                  if (_pickingImage)
                    const SizedBox(
                      width: 104,
                      height: 104,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            TextButton(
              onPressed: _pickingImage ? null : _showPhotoOptions,
              child: const Text('Change profile picture'),
            ),
            const SizedBox(height: 16),
            _field(_fullName, 'Full name'),
            const SizedBox(height: 14),
            _field(_nickName, 'Nick name'),
            const SizedBox(height: 14),
            _field(_email, 'Email', keyboard: TextInputType.emailAddress),
            const SizedBox(height: 14),
            _field(_phone, 'Phone number', keyboard: TextInputType.phone),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _country,
              decoration: const InputDecoration(labelText: 'Country'),
              items: _countries
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) => setState(() => _country = v!),
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<String>(
              initialValue: _gender,
              decoration: const InputDecoration(labelText: 'Gender'),
              items: _genders
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) => setState(() => _gender = v!),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _address,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Address',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('SUBMIT'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    TextInputType? keyboard,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(labelText: label),
    );
  }
}
