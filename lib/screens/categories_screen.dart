import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';
//import '../models/models.dart';
import '../utils/mock_data.dart';
import '../widgets/common_widgets.dart';
import '../routes/app_routes.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cats = MockData.categories;
    final colors = AppColors.categoryColors;
    final iconColors = AppColors.categoryIconColors;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('All Specialties', style: AppTextStyles.h3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${cats.length} specialties available',
              style: AppTextStyles.bodyMd,
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.4,
                ),
                itemCount: cats.length,
                itemBuilder: (_, i) {
                  final cat = cats[i];
                  final bg = colors[i % colors.length];
                  final ic = iconColors[i % iconColors.length];

                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DoctorListBySpecialtyScreen(
                              specialty: cat.name),
                        ),
                      );
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: ic.withOpacity(0.15), width: 1),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment:
                              MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(cat.icon,
                                    style:
                                        const TextStyle(fontSize: 28)),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: ic.withOpacity(0.15),
                                    borderRadius:
                                        BorderRadius.circular(6),
                                  ),
                                  child: Text('${cat.count}',
                                      style: AppTextStyles.labelSm
                                          .copyWith(color: ic)),
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(cat.name,
                                    style: AppTextStyles.h5
                                        .copyWith(color: ic)),
                                Text('doctors available',
                                    style: AppTextStyles.caption),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Doctor List filtered by specialty ─────────────────────────────────────────
class DoctorListBySpecialtyScreen extends StatelessWidget {
  final String specialty;

  const DoctorListBySpecialtyScreen(
      {super.key, required this.specialty});

  @override
  Widget build(BuildContext context) {
    final docs = MockData.doctors
        .where((d) => d.specialty == specialty)
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: AppColors.textPrimary, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(specialty, style: AppTextStyles.h3),
      ),
      body: docs.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceLight,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.search_off_rounded,
                        size: 36, color: AppColors.textTertiary),
                  ),
                  const SizedBox(height: 16),
                  Text('No doctors found', style: AppTextStyles.h4),
                  const SizedBox(height: 6),
                  Text('Try a different specialty',
                      style: AppTextStyles.bodyMd),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(AppDimensions.paddingMD),
              itemCount: docs.length,
              itemBuilder: (_, i) => DoctorCard(
                doctor: docs[i],
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.doctorDetail,
                  arguments: {'doctor': docs[i]},
                ),
              ),
            ),
    );
  }
}