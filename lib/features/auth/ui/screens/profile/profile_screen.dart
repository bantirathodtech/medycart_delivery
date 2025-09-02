import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../../../../../core/data/local/shared_prefs.dart';
import '../../../../../core/ui/components/appBar/app_bar.dart';
import '../../../../../core/ui/components/button/custom_button.dart';
import '../../../../../core/ui/constants/app_colors.dart';
import '../../../../../core/ui/utils/responsive_utils.dart';
import '../../../../notification/notification_icon.dart';
import '../../../viewmodel/auth_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _areaIdController = TextEditingController();
  bool _isEditing = false;

  File? _imageFile;
  String? _imageUrl;
  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<AuthProvider>(context, listen: false).refreshUserData();
      _loadUserData();
    });
  }

  Future<void> _loadUserData() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (authProvider.user != null) {
      setState(() {
        _nameController.text = authProvider.user?.name ?? '';
        _emailController.text = authProvider.user?.email ?? '';
        _phoneController.text = authProvider.user?.phoneNumber ?? '';
        _areaIdController.text = authProvider.user?.areaId ?? '';
        // _imageUrl = authProvider.user?.imageUrl;
      });
    } else {
      // Fallback to SharedPreferences
      final name = await SharedPrefs.getUserName() ?? '';
      final email = await SharedPrefs.getUserEmail() ?? '';
      final phone = await SharedPrefs.getUserPhone() ?? '';
      final areaId = await SharedPrefs.getUserAreaId() ?? '';
      final imageUrl = await SharedPrefs.getUserImageUrl();
      setState(() {
        _nameController.text = name;
        _emailController.text = email;
        _phoneController.text = phone;
        _areaIdController.text = areaId;
        _imageUrl = imageUrl;
      });
    }
  }

  Future<void> _pickImage() async {
    try {
      final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        setState(() {
          _imageFile = File(pickedFile.path);
          _imageUrl = pickedFile.path; // Update the displayed image immediately
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }

  Future<void> _updateProfile() async {
    try {
      await Provider.of<AuthProvider>(context, listen: false).updateProfile(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        areaId: _areaIdController.text.trim(),
        imagePath: _imageFile?.path,
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to update profile: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isEditing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'Profile',
        actions: [
          // IconButton(
          //   icon: Icon(Icons.refresh, color: AppColors.white),
          //   onPressed: () async {
          //     final customerId = await SharedPrefs.getUserId();
          //     if (customerId != null) {
          //       // await Provider.of<CartProvider>(context, listen: false)
          //       //     .fetchCartItems(customerId);
          //     }
          //   },
          // ),
          NotificationIcon(),
        ],
      ),
      // appBar: AppBar(
      //   backgroundColor: AppColors.primary,
      //   iconTheme: const IconThemeData(color: AppColors.white),
      //   title: const Text(
      //     'Profile',
      //     style: TextStyle(color: Colors.white),
      //   ),
      //   centerTitle: true,
      //   actions: [
      //     if (_isEditing)
      //       IconButton(
      //         icon: const Icon(Icons.camera_alt),
      //         onPressed: _pickImage,
      //         tooltip: 'Change profile picture',
      //       ),
      //   ],
      // ),
      body: Consumer<AuthProvider>(
        builder: (context, authProvider, child) {
          if (authProvider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (_nameController.text.isEmpty && _emailController.text.isEmpty) {
            return const Center(child: Text('No user data available'));
          }
          return Padding(
            padding: ResponsiveUtils.getPadding(context),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: _isEditing ? _pickImage : null,
                    child: CircleAvatar(
                      radius: 50.r,
                      backgroundColor: AppColors.primary,
                      backgroundImage:
                          _imageFile != null ? FileImage(_imageFile!) : null,
                      child: _getProfileImage() == null
                          ? const Icon(Icons.person,
                              size: 50, color: Colors.white)
                          : null,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  TextField(
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Name',
                      border: const OutlineInputBorder(),
                      enabled: _isEditing,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  TextField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      border: const OutlineInputBorder(),
                      enabled: _isEditing,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  TextField(
                    controller: _phoneController,
                    decoration: InputDecoration(
                      labelText: 'Phone',
                      border: const OutlineInputBorder(),
                      enabled: _isEditing,
                    ),
                  ),
                  SizedBox(height: 16.h),
                  TextField(
                    controller: _areaIdController,
                    decoration: InputDecoration(
                      labelText: 'Address',
                      border: const OutlineInputBorder(),
                      enabled: _isEditing,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  CustomButton(
                    text: _isEditing ? 'Save Profile' : 'Edit Profile',
                    onPressed: () {
                      if (_isEditing) {
                        _updateProfile();
                      } else {
                        setState(() => _isEditing = true);
                      }
                    },
                  ),
                  if (authProvider.errorMessage != null)
                    Padding(
                      padding: EdgeInsets.only(top: 10.h),
                      child: Text(
                        authProvider.errorMessage!,
                        style: TextStyle(color: AppColors.error),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  ImageProvider? _getProfileImage() {
    if (_imageFile != null) {
      return FileImage(_imageFile!);
    } else if (_imageUrl != null) {
      if (_imageUrl!.startsWith('http')) {
        return NetworkImage(_imageUrl!);
      } else {
        return FileImage(File(_imageUrl!));
      }
    }
    return null;
  }
}
