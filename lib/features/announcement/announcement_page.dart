import 'package:flutter/material.dart';
import 'package:aplikasi_lms/core/theme/colors.dart';
import 'package:aplikasi_lms/core/utils/dummy_data.dart';
import 'package:aplikasi_lms/models/announcement_model.dart';
import 'package:aplikasi_lms/widgets/custom_card.dart';
import 'package:intl/intl.dart';

class AnnouncementPage extends StatelessWidget {
  const AnnouncementPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final announcements = DummyData.announcements;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Pengumuman'),
        elevation: 2,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: announcements.length,
        itemBuilder: (context, index) {
          final announcement = announcements[index];
          return Padding(
            padding: EdgeInsets.only(bottom: 12),
            child: _AnnouncementCard(
              announcement: announcement,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AnnouncementDetailPage(announcement: announcement),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class _AnnouncementCard extends StatelessWidget {
  final Announcement announcement;
  final VoidCallback onTap;

  const _AnnouncementCard({
    Key? key,
    required this.announcement,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return CustomCard(
      onTap: onTap,
      margin: EdgeInsets.zero,
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category Badge
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getCategoryColor(announcement.category)
                            .withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        announcement.category,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: _getCategoryColor(announcement.category),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    SizedBox(height: 8),
                    // Title
                    Text(
                      announcement.title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Icon(Icons.chevron_right, color: AppColors.grey),
            ],
          ),
          SizedBox(height: 12),
          // Content Preview
          Text(
            announcement.preview,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 12),
          // Footer
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                announcement.author,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                '${announcement.createdAt.day}/${announcement.createdAt.month}/${announcement.createdAt.year}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Important':
        return AppColors.error;
      case 'Event':
        return AppColors.secondary;
      case 'Opportunity':
        return AppColors.success;
      default:
        return AppColors.primary;
    }
  }
}

class AnnouncementDetailPage extends StatelessWidget {
  final Announcement announcement;

  const AnnouncementDetailPage({Key? key, required this.announcement})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('EEEE, dd MMMM yyyy HH:mm');

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Detail Pengumuman'),
        elevation: 2,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Card
            Container(
              color: AppColors.white,
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category Badge
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: _getCategoryColor(announcement.category)
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      announcement.category,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: _getCategoryColor(announcement.category),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 12),
                  // Title
                  Text(
                    announcement.title,
                    style: Theme.of(context).textTheme.displaySmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  // Author & Date
                  Row(
                    children: [
                      Icon(Icons.person_outline, size: 16, color: AppColors.grey),
                      SizedBox(width: 8),
                      Text(
                        announcement.author,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      SizedBox(width: 20),
                      Icon(Icons.schedule, size: 16, color: AppColors.grey),
                      SizedBox(width: 8),
                      Text(
                        dateFormat.format(announcement.createdAt),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Divider(height: 1),
            // Content
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    announcement.content,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.6,
                    ),
                  ),
                  SizedBox(height: 24),
                  // Attachments
                  if (announcement.attachments.isNotEmpty) ...[
                    Text(
                      'Lampiran',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    ...announcement.attachments
                        .map((attachment) => Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: _AttachmentTile(filename: attachment),
                        ))
                        .toList(),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Important':
        return AppColors.error;
      case 'Event':
        return AppColors.secondary;
      case 'Opportunity':
        return AppColors.success;
      default:
        return AppColors.primary;
    }
  }
}

class _AttachmentTile extends StatelessWidget {
  final String filename;

  const _AttachmentTile({Key? key, required this.filename}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isImage = filename.toLowerCase().endsWith('.jpg') ||
        filename.toLowerCase().endsWith('.png');
    final isPdf = filename.toLowerCase().endsWith('.pdf');

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: AppColors.greyLight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Icon(
            isImage
                ? Icons.image
                : isPdf
                    ? Icons.picture_as_pdf
                    : Icons.insert_drive_file,
            color: AppColors.primary,
            size: 20,
          ),
        ),
      ),
      title: Text(
        filename,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      trailing: Icon(Icons.download, color: AppColors.primary),
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Download: $filename')),
        );
      },
    );
  }
}
