import 'package:flutter/material.dart';
import 'package:aplikasi_lms/core/theme/colors.dart';
import 'package:aplikasi_lms/core/utils/dummy_data.dart';
import 'package:aplikasi_lms/widgets/custom_button.dart';
import 'package:aplikasi_lms/widgets/custom_card.dart';
import 'package:image_picker/image_picker.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  XFile? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primary, AppColors.primaryDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: EdgeInsets.all(20),
                child: Stack(
                  children: [
                    // Decorative icons
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Icon(
                        Icons.star,
                        size: 20,
                        color: AppColors.white.withOpacity(0.3),
                      ),
                    ),
                    Positioned(
                      top: 50,
                      right: 20,
                      child: Icon(
                        Icons.book,
                        size: 24,
                        color: AppColors.white.withOpacity(0.3),
                      ),
                    ),
                    Positioned(
                      bottom: 30,
                      left: 30,
                      child: Icon(
                        Icons.school,
                        size: 18,
                        color: AppColors.white.withOpacity(0.3),
                      ),
                    ),
                    Column(
                      children: [
                        // Avatar
                        GestureDetector(
                          onTap: _pickImage,
                          child: Stack(
                            children: [
                              Container(
                                width: 100,
                                height: 100,
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(50),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black12,
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(50),
                                  child: _selectedImage != null
                                      ? Image.network(
                                          _selectedImage!.path,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Center(
                                              child: Icon(
                                                Icons.person,
                                                size: 50,
                                                color: AppColors.primary,
                                              ),
                                            );
                                          },
                                        )
                                      : Image.asset(
                                          user.profileImageUrl,
                                          fit: BoxFit.cover,
                                          errorBuilder: (context, error, stackTrace) {
                                            return Center(
                                              child: Icon(
                                                Icons.person,
                                                size: 50,
                                                color: AppColors.primary,
                                              ),
                                            );
                                          },
                                        ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: Container(
                                  width: 30,
                                  height: 30,
                                  decoration: BoxDecoration(
                                    color: AppColors.primary,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(color: AppColors.white, width: 2),
                                  ),
                                  child: Icon(
                                    Icons.camera_alt,
                                    color: AppColors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16),
                        // User Info
                        Text(
                          user.name,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            color: AppColors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        SizedBox(height: 8),
                        Text(
                          user.department,
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Content
              Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Personal Info Card
                    CustomCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Informasi Pribadi',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          SizedBox(height: 16),
                          _InfoItem(
                            icon: Icons.badge,
                            label: 'NIM',
                            value: user.nim,
                          ),
                          SizedBox(height: 12),
                          _InfoItem(
                            icon: Icons.email,
                            label: 'Email',
                            value: user.email,
                          ),
                          SizedBox(height: 12),
                          _InfoItem(
                            icon: Icons.phone,
                            label: 'Telepon',
                            value: user.phoneNumber,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    // Bio Card
                    if (user.bio != null) ...[
                      CustomCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Tentang Saya',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              user.bio ?? '',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    height: 1.6,
                                  ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 16),
                    ],
                    // Menu Items
                    Text(
                      'Pengaturan',
                      style: Theme.of(context)
                          .textTheme
                          .titleLarge
                          ?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    SizedBox(height: 12),
                    _MenuCard(
                      icon: Icons.edit,
                      label: 'Edit Profil',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Edit Profil Belum Tersedia')),
                        );
                      },
                    ),
                    SizedBox(height: 8),
                    _MenuCard(
                      icon: Icons.help_outline,
                      label: 'Bantuan & Panduan',
                      onTap: () {
                        _showHelpBottomSheet(context);
                      },
                    ),
                    SizedBox(height: 8),
                    _MenuCard(
                      icon: Icons.settings,
                      label: 'Pengaturan Akun',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Pengaturan Belum Tersedia')),
                        );
                      },
                    ),
                    SizedBox(height: 8),
                    _MenuCard(
                      icon: Icons.info_outline,
                      label: 'Tentang Aplikasi',
                      onTap: () {
                        _showAboutDialog(context);
                      },
                    ),
                    SizedBox(height: 20),
                    // Logout Button
                    SizedBox(
                      width: double.infinity,
                      child: CustomButton(
                        label: 'Keluar',
                        onPressed: () {
                          _showLogoutDialog(context);
                        },
                        type: ButtonType.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHelpBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _HelpBottomSheet(),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Tentang LMS'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Learning Management System'),
            SizedBox(height: 8),
            Text('Versi 1.0.0'),
            SizedBox(height: 8),
            Text('Platform pembelajaran terpadu untuk kesuksesan akademik Anda.'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Konfirmasi Keluar'),
        content: Text('Apakah Anda yakin ingin keluar dari aplikasi?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Navigate to login
              Navigator.pushNamedAndRemoveUntil(
                context,
                '/login',
                (route) => false,
              );
            },
            child: Text(
              'Keluar',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    Key? key,
    required this.icon,
    required this.label,
    required this.value,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuCard({
    Key? key,
    required this.icon,
    required this.label,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(icon, color: AppColors.primary, size: 24),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  label,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              Icon(Icons.chevron_right, color: AppColors.grey, size: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _HelpBottomSheet extends StatefulWidget {
  @override
  State<_HelpBottomSheet> createState() => __HelpBottomSheetState();
}

class __HelpBottomSheetState extends State<_HelpBottomSheet> {
  int _selectedLanguage = 0; // 0 = Indonesian, 1 = English

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text(
            'Bantuan & Panduan',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          // Language Selector
          Text(
            'Pilih Bahasa:',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _LanguageButton(
                  label: 'Bahasa Indonesia',
                  isSelected: _selectedLanguage == 0,
                  onTap: () {
                    setState(() => _selectedLanguage = 0);
                  },
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _LanguageButton(
                  label: 'English',
                  isSelected: _selectedLanguage == 1,
                  onTap: () {
                    setState(() => _selectedLanguage = 1);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          // Help Content
          Expanded(
            child: SingleChildScrollView(
              child: _selectedLanguage == 0
                  ? _HelpContentIndonesian()
                  : _HelpContentEnglish(),
            ),
          ),
          SizedBox(height: 16),
          // Close Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Tutup'),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _LanguageButton({
    Key? key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: isSelected ? AppColors.primary : AppColors.greyLight,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Center(
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isSelected ? AppColors.white : AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HelpContentIndonesian extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HelpSection(
          title: 'Memulai',
          content: 'Selamat datang di LMS Flutter! Untuk memulai, login dengan email atau NIM Anda.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Kelas & Modul',
          content: 'Lihat semua kelas Anda di halaman Beranda. Klik kelas untuk melihat modul dan materi pembelajaran.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Pengumuman',
          content: 'Jangan lewatkan pengumuman penting. Periksa halaman Pengumuman secara berkala untuk update terbaru.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Notifikasi',
          content: 'Aktifkan notifikasi untuk mendapatkan update tentang tugas, kuis, dan pengumuman baru.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Profil',
          content: 'Kelola informasi profil Anda di halaman Profil. Anda dapat mengubah foto, biodata, dan pengaturan akun.',
        ),
      ],
    );
  }
}

class _HelpContentEnglish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _HelpSection(
          title: 'Getting Started',
          content: 'Welcome to LMS Flutter! To get started, login with your email or student ID.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Classes & Modules',
          content: 'View all your classes on the Home page. Click a class to see modules and learning materials.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Announcements',
          content: 'Don\'t miss important announcements. Check the Announcements page regularly for updates.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Notifications',
          content: 'Enable notifications to get updates about assignments, quizzes, and new announcements.',
        ),
        SizedBox(height: 16),
        _HelpSection(
          title: 'Profile',
          content: 'Manage your profile information on the Profile page. You can change your photo and account settings.',
        ),
      ],
    );
  }
}

class _HelpSection extends StatelessWidget {
  final String title;
  final String content;

  const _HelpSection({
    Key? key,
    required this.title,
    required this.content,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 6),
        Text(
          content,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
