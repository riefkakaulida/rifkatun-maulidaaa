import 'package:flutter/material.dart';
import 'package:aplikasi_lms/core/theme/colors.dart';
import 'package:aplikasi_lms/core/utils/dummy_data.dart';
import 'package:aplikasi_lms/widgets/custom_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final user = DummyData.currentUser;
    final courses = DummyData.courses;
    final activeCourses = courses.where((c) => !c.isCompleted).toList();

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.background, AppColors.background.withOpacity(0.8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          children: [
            // Floating decorative icons
            Positioned(
              top: 100,
              left: 50,
              child: Icon(
                Icons.star,
                size: 24,
                color: AppColors.primary.withOpacity(0.1),
              ),
            ),
            Positioned(
              top: 200,
              right: 30,
              child: Icon(
                Icons.book,
                size: 32,
                color: AppColors.primary.withOpacity(0.1),
              ),
            ),
            Positioned(
              bottom: 300,
              left: 20,
              child: Icon(
                Icons.school,
                size: 28,
                color: AppColors.primary.withOpacity(0.1),
              ),
            ),
            SafeArea(
              child: CustomScrollView(
                slivers: [
              // App Bar
              SliverAppBar(
                backgroundColor: AppColors.primary,
                elevation: 0,
                pinned: false,
                flexibleSpace: FlexibleSpaceBar(
                  title: Text('Beranda'),
                  centerTitle: false,
                ),
                actions: [
                  IconButton(
                    icon: Icon(Icons.notifications_outlined),
                    onPressed: () {
                      // Navigate to notifications
                    },
                    tooltip: 'Notifications',
                  ),
                ],
              ),
              // Content
              SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Greeting Card
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: CustomCard(
                        backgroundColor: AppColors.primary,
                        padding: EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selamat Pagi, ${user.name.split(' ')[0]}! 👋',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Anda memiliki ${activeCourses.length} kelas yang sedang berlangsung',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.white.withOpacity(0.9),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Quick Stats
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: CustomCard(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.book_outlined,
                                      color: AppColors.primary, size: 28),
                                  SizedBox(height: 8),
                                  Text(
                                    '${courses.length}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  Text(
                                    'Kelas Aktif',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: CustomCard(
                              padding: EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.check_circle_outline,
                                      color: AppColors.success, size: 28),
                                  SizedBox(height: 8),
                                  Text(
                                    '${courses.where((c) => c.isCompleted).length}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                  ),
                                  Text(
                                    'Selesai',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 24),
                    // Section Title
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Kelas Terbaru',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                    ),
                    SizedBox(height: 12),
                  ],
                ),
              ),
              // Course List
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final course = courses[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: _CourseCard(course: course),
                      );
                    },
                    childCount: courses.length,
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(height: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CourseCard extends StatelessWidget {
  final dynamic course;

  const _CourseCard({Key? key, required this.course}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CustomCard(
      onTap: () {
        // Navigate to course detail
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Course Image Placeholder
          Container(
            width: double.infinity,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                colors: [AppColors.primary, AppColors.primaryDark],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Icon(
                Icons.school,
                size: 48,
                color: AppColors.white.withOpacity(0.6),
              ),
            ),
          ),
          SizedBox(height: 12),
          // Course Title
          Text(
            course.title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4),
          // Instructor
          Text(
            course.instructor,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 12),
          // Progress Bar
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: course.progress / 100,
              minHeight: 6,
              backgroundColor: AppColors.greyLight,
              valueColor:
                  AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ),
          SizedBox(height: 8),
          // Progress Text
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${course.completedModules}/${course.totalModules} Modul',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                '${course.progress.toStringAsFixed(0)}%',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          // Course Info
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.star, size: 16, color: AppColors.warning),
                  SizedBox(width: 4),
                  Text(
                    '${course.rating}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              Row(
                children: [
                  Icon(Icons.person_outlined, size: 16, color: AppColors.grey),
                  SizedBox(width: 4),
                  Text(
                    '${course.students} siswa',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
