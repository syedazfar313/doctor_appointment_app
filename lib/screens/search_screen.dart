import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';
import '../routes/app_routes.dart';
import '../widgets/common_widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _selectedSpecialty = 'All';
  String _selectedCity = 'All';
  DateTime? _selectedDate;

  final List<String> _specialties = [
    'All',
    'Cardiologist',
    'Neurologist',
    'Pediatrician',
    'Psychiatrist',
    'Orthopedic',
    'Dermatologist',
    'Gynecologist',
  ];

  final List<String> _cities = [
    'All',
    'Lahore',
    'Karachi',
    'Islamabad',
    'Rawalpindi',
    'Faisalabad',
    'Multan',
    'Peshawar',
  ];

  List<Doctor> get _filteredDoctors {
    return MockData.doctors.where((d) {
      final matchesQuery = _query.isEmpty ||
          d.name.toLowerCase().contains(_query.toLowerCase()) ||
          d.specialty.toLowerCase().contains(_query.toLowerCase()) ||
          d.location.toLowerCase().contains(_query.toLowerCase());
      final matchesSpecialty =
          _selectedSpecialty == 'All' || d.specialty == _selectedSpecialty;
      final matchesCity =
          _selectedCity == 'All' || d.location == _selectedCity;
      return matchesQuery && matchesSpecialty && matchesCity;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios,
              color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Doctor Dhundein', style: AppTextStyles.h3),
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Apna Specialist\nDhundein', style: AppTextStyles.h2),
            const SizedBox(height: 20),
            // Search box
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.cardBackground,
                borderRadius:
                    BorderRadius.circular(AppDimensions.radiusLG),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Search field
                  TextField(
                    controller: _searchController,
                    onChanged: (v) => setState(() => _query = v),
                    style: AppTextStyles.bodyLarge.copyWith(fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Doctor ya specialty likein...',
                      prefixIcon: const Icon(Icons.search,
                          color: AppColors.textHint),
                      filled: true,
                      fillColor: AppColors.surfaceLight,
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  // City dropdown
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          color: AppColors.textHint, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedCity,
                            isExpanded: true,
                            isDense: true,
                            items: _cities
                                .map((c) => DropdownMenuItem(
                                    value: c, child: Text(c)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null)
                                setState(() => _selectedCity = val);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: AppColors.divider, height: 16),
                  // Specialty dropdown
                  Row(
                    children: [
                      const Icon(Icons.medical_services_outlined,
                          color: AppColors.textHint, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: _selectedSpecialty,
                            isExpanded: true,
                            isDense: true,
                            items: _specialties
                                .map((s) => DropdownMenuItem(
                                    value: s, child: Text(s)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null)
                                setState(() => _selectedSpecialty = val);
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(color: AppColors.divider, height: 16),
                  // Date picker
                  GestureDetector(
                    onTap: _pickDate,
                    child: Row(
                      children: [
                        const Icon(Icons.calendar_today_outlined,
                            color: AppColors.textHint, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          _selectedDate != null
                              ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                              : 'Tarikh chunein',
                          style: AppTextStyles.bodyMedium,
                        ),
                        const Spacer(),
                        const Icon(Icons.chevron_right,
                            color: AppColors.textHint, size: 18),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  CustomButton(
                    label: 'Dhundein',
                    onTap: () => setState(() {}),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // City filter chips
            SizedBox(
              height: 36,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _cities.length,
                itemBuilder: (_, i) {
                  final city = _cities[i];
                  final isSelected = _selectedCity == city;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCity = city),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.cardBackground,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                      ),
                      child: Text(
                        city,
                        style: AppTextStyles.caption.copyWith(
                          color: isSelected
                              ? Colors.white
                              : AppColors.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '${_filteredDoctors.length} Doctor mile',
              style: AppTextStyles.label,
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _filteredDoctors.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.search_off,
                              size: 60, color: AppColors.textHint),
                          const SizedBox(height: 12),
                          Text('Koi doctor nahi mila',
                              style: AppTextStyles.bodyMedium),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredDoctors.length,
                      itemBuilder: (_, i) => DoctorCard(
                        doctor: _filteredDoctors[i],
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.doctorDetail,
                          arguments: {'doctor': _filteredDoctors[i]},
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
              primary: AppColors.primary),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }
}