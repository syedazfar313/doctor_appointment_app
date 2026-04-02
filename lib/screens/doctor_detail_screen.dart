import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';
import '../models/models.dart';
import '../routes/app_routes.dart';
import '../widgets/common_widgets.dart';

class DoctorDetailScreen extends StatefulWidget {
  final Doctor doctor;

  const DoctorDetailScreen({super.key, required this.doctor});

  @override
  State<DoctorDetailScreen> createState() => _DoctorDetailScreenState();
}

class _DoctorDetailScreenState extends State<DoctorDetailScreen> {
  bool _isFavourite = false;

  @override
  Widget build(BuildContext context) {
    final doc = widget.doctor;
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          _buildSliverAppBar(doc),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppDimensions.paddingMD),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDoctorHeader(doc),
                  const SizedBox(height: 20),
                  _buildStats(doc),
                  const SizedBox(height: 24),
                  Text('About ${doc.name.split(' ').first}',
                      style: AppTextStyles.h4),
                  const SizedBox(height: 10),
                  Text(doc.about,
                      style: AppTextStyles.bodyMedium.copyWith(height: 1.7)),
                  const SizedBox(height: 24),
                  Text('Reviews', style: AppTextStyles.h4),
                  const SizedBox(height: 12),
                  _buildReviews(),
                  const SizedBox(height: 30),
                  Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: 'Send Message',
                          isOutlined: true,
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.chat,
                            arguments: {
                              'doctorName': doc.name,
                              'doctorSpecialty': doc.specialty,
                            },
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomButton(
                          label: 'Book Now',
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRoutes.appointmentBooking,
                            arguments: {'doctor': doc},
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverAppBar _buildSliverAppBar(Doctor doc) {
    return SliverAppBar(
      expandedHeight: 280,
      pinned: true,
      backgroundColor: AppColors.primary,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
        onPressed: () => Navigator.pop(context),
      ),
      actions: [
        IconButton(
          icon: Icon(
            _isFavourite ? Icons.favorite : Icons.favorite_border,
            color: _isFavourite ? Colors.red : Colors.white,
          ),
          onPressed: () => setState(() => _isFavourite = !_isFavourite),
        ),
        IconButton(
          icon: const Icon(Icons.share_outlined, color: Colors.white),
          onPressed: () {},
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
          child: Stack(
            children: [
              // Background circle decoration
              Positioned(
                right: -40,
                top: -40,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.07),
                  ),
                ),
              ),
              Positioned(
                left: -30,
                bottom: -20,
                child: Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.accent.withOpacity(0.2),
                  ),
                ),
              ),
              // Doctor avatar
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 40),
                    Container(
                      width: 110,
                      height: 110,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 3),
                      ),
                      child: Center(
                        child: Text(
                          doc.name.split(' ').last[0],
                          style: AppTextStyles.h1White.copyWith(fontSize: 44),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(doc.name, style: AppTextStyles.h3White),
                    const SizedBox(height: 4),
                    Text(doc.qualification,
                        style:
                            AppTextStyles.captionWhite.copyWith(fontSize: 12)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDoctorHeader(Doctor doc) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceLight,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(doc.specialty,
                  style: AppTextStyles.caption
                      .copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
            ),
            const Spacer(),
            RatingStars(rating: doc.rating),
            const SizedBox(width: 4),
            Text('${doc.rating}', style: AppTextStyles.label),
            Text(' (${doc.reviews})', style: AppTextStyles.caption),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(Icons.location_on, color: AppColors.primary, size: 16),
            const SizedBox(width: 4),
            Text(doc.location, style: AppTextStyles.bodyMedium),
          ],
        ),
      ],
    );
  }

  Widget _buildStats(Doctor doc) {
    final stats = [
      _StatItem(label: 'Patients', value: doc.patients, icon: Icons.people),
      _StatItem(
          label: 'Experience',
          value: '${doc.experience} Yrs',
          icon: Icons.workspace_premium),
      _StatItem(
          label: 'Reviews',
          value: '${doc.reviews ~/ 1000 > 0 ? '${(doc.reviews / 1000).toStringAsFixed(1)}K' : doc.reviews}',
          icon: Icons.star),
    ];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.primaryGradient,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: stats.map((s) {
          return Column(
            children: [
              Icon(s.icon, color: Colors.white70, size: 20),
              const SizedBox(height: 4),
              Text(s.value,
                  style: AppTextStyles.h3White
                      .copyWith(fontWeight: FontWeight.w700)),
              Text(s.label,
                  style:
                      AppTextStyles.captionWhite.copyWith(fontSize: 11)),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildReviews() {
    return Column(
      children: [
        _ReviewCard(
            name: 'Sarah Johnson',
            comment:
                'Dr. was very professional and took time to explain everything thoroughly.',
            rating: 5.0,
            time: '2 days ago'),
        const SizedBox(height: 10),
        _ReviewCard(
            name: 'Michael Chen',
            comment: 'Great experience overall. Highly recommend!',
            rating: 4.5,
            time: '1 week ago'),
      ],
    );
  }
}

class _StatItem {
  final String label;
  final String value;
  final IconData icon;

  _StatItem({required this.label, required this.value, required this.icon});
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String comment;
  final double rating;
  final String time;

  const _ReviewCard({
    required this.name,
    required this.comment,
    required this.rating,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.surfaceLight,
                child: Text(name[0],
                    style: AppTextStyles.label
                        .copyWith(color: AppColors.primary)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: AppTextStyles.label),
                    Text(time, style: AppTextStyles.caption),
                  ],
                ),
              ),
              RatingStars(rating: rating, size: 14),
            ],
          ),
          const SizedBox(height: 8),
          Text(comment, style: AppTextStyles.bodyMedium),
        ],
      ),
    );
  }
}
