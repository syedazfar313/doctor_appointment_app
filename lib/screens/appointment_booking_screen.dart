import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/app_colors.dart';
import '../constants/app_text_styles.dart';
import '../constants/app_constants.dart';
import '../models/models.dart';
import '../utils/mock_data.dart';
import '../widgets/common_widgets.dart';

class AppointmentBookingScreen extends StatefulWidget {
  final Doctor doctor;

  const AppointmentBookingScreen({super.key, required this.doctor});

  @override
  State<AppointmentBookingScreen> createState() =>
      _AppointmentBookingScreenState();
}

class _AppointmentBookingScreenState extends State<AppointmentBookingScreen> {
  DateTime _selectedDate = DateTime.now();
  List<List<TimeSlot>> _timeSlots = [];
  int _selectedSlotGroup = -1;
  int _selectedSlotIndex = -1;

  final List<String> _slotLabels = [
    AppStrings.morning,
    AppStrings.afternoon,
    AppStrings.evening,
  ];

  @override
  void initState() {
    super.initState();
    _timeSlots = MockData.timeSlots
        .map((group) => group.map((s) => TimeSlot(time: s.time, isAvailable: s.isAvailable)).toList())
        .toList();
  }

  void _selectSlot(int group, int index) {
    setState(() {
      // Deselect previous
      if (_selectedSlotGroup >= 0 && _selectedSlotGroup < _timeSlots.length) {
        for (var s in _timeSlots[_selectedSlotGroup]) {
          s.isSelected = false;
        }
      }
      _selectedSlotGroup = group;
      _selectedSlotIndex = index;
      _timeSlots[group][index].isSelected = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final doc = widget.doctor;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Appointment', style: AppTextStyles.h3),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.paddingMD),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDoctorCard(doc),
            const SizedBox(height: 24),
            _buildMonthSelector(),
            const SizedBox(height: 16),
            _buildDatePicker(),
            const SizedBox(height: 24),
            ..._buildSlotSections(),
            const SizedBox(height: 30),
            CustomButton(
              label: AppStrings.confirmAppointment,
              onTap: _selectedSlotGroup >= 0 ? _confirmBooking : () {},
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildDoctorCard(Doctor doc) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(AppDimensions.radiusLG),
        boxShadow: [BoxShadow(color: AppColors.shadow, blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(AppDimensions.radiusMD),
            ),
            child: Center(
              child: Text(
                doc.name.split(' ').last[0],
                style: AppTextStyles.h3White,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(doc.name, style: AppTextStyles.h4),
                Text(doc.specialty, style: AppTextStyles.bodyMedium),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: AppColors.accent, size: 14),
                    const SizedBox(width: 2),
                    Text('${doc.rating}', style: AppTextStyles.label),
                    Text(' (${doc.reviews} reviews)', style: AppTextStyles.caption),
                  ],
                ),
              ],
            ),
          ),
          Text(doc.consultationFee,
              style: AppTextStyles.h4.copyWith(color: AppColors.primary)),
        ],
      ),
    );
  }

  Widget _buildMonthSelector() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => setState(() {
            _selectedDate = DateTime(
                _selectedDate.year, _selectedDate.month - 1, 1);
          }),
          child: const Icon(Icons.chevron_left, color: AppColors.textPrimary),
        ),
        Text(
          DateFormat('MMMM y').format(_selectedDate),
          style: AppTextStyles.h4,
        ),
        GestureDetector(
          onTap: () => setState(() {
            _selectedDate = DateTime(
                _selectedDate.year, _selectedDate.month + 1, 1);
          }),
          child: const Icon(Icons.chevron_right, color: AppColors.textPrimary),
        ),
      ],
    );
  }

  Widget _buildDatePicker() {
    final daysInMonth =
        DateUtils.getDaysInMonth(_selectedDate.year, _selectedDate.month);
    final firstDay =
        DateTime(_selectedDate.year, _selectedDate.month, 1).weekday;
    final dayLabels = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];

    return Column(
      children: [
        // Day headers
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: dayLabels
              .map((d) => SizedBox(
                    width: 36,
                    child: Text(d,
                        style: AppTextStyles.caption,
                        textAlign: TextAlign.center),
                  ))
              .toList(),
        ),
        const SizedBox(height: 8),
        // Calendar grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 6,
            crossAxisSpacing: 4,
            childAspectRatio: 1,
          ),
          itemCount: daysInMonth + (firstDay % 7),
          itemBuilder: (_, i) {
            final offset = firstDay % 7;
            if (i < offset) return const SizedBox();
            final day = i - offset + 1;
            final date = DateTime(_selectedDate.year, _selectedDate.month, day);
            final isSelected = date.day == _selectedDate.day &&
                date.month == _selectedDate.month &&
                date.year == _selectedDate.year;
            final isToday = date.day == DateTime.now().day &&
                date.month == DateTime.now().month &&
                date.year == DateTime.now().year;
            final isPast = date.isBefore(DateTime.now().subtract(const Duration(days: 1)));

            return GestureDetector(
              onTap: isPast ? null : () => setState(() => _selectedDate = date),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : isToday
                          ? AppColors.surfaceLight
                          : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Center(
                  child: Text(
                    '$day',
                    style: AppTextStyles.label.copyWith(
                      color: isSelected
                          ? Colors.white
                          : isPast
                              ? AppColors.textHint
                              : AppColors.textPrimary,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  List<Widget> _buildSlotSections() {
    return List.generate(_slotLabels.length, (groupIndex) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_slotLabels[groupIndex], style: AppTextStyles.label),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(
              _timeSlots[groupIndex].length,
              (slotIndex) {
                final slot = _timeSlots[groupIndex][slotIndex];
                final isSelected = slot.isSelected;
                final isUnavailable = !slot.isAvailable;

                return GestureDetector(
                  onTap: isUnavailable
                      ? null
                      : () => _selectSlot(groupIndex, slotIndex),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary
                          : isUnavailable
                              ? AppColors.surfaceLight
                              : AppColors.cardBackground,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : isUnavailable
                                ? AppColors.border
                                : AppColors.border,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: AppColors.primary.withOpacity(0.3),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              )
                            ]
                          : [],
                    ),
                    child: Text(
                      slot.time,
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isSelected
                            ? Colors.white
                            : isUnavailable
                                ? AppColors.textHint
                                : AppColors.textPrimary,
                        fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      );
    });
  }

  void _confirmBooking() {
    final slot =
        _timeSlots[_selectedSlotGroup][_selectedSlotIndex];
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Container(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            const Icon(Icons.check_circle, color: AppColors.success, size: 56),
            const SizedBox(height: 16),
            Text('Appointment Confirmed!', style: AppTextStyles.h3),
            const SizedBox(height: 8),
            Text(
              'Your appointment with ${widget.doctor.name}\non ${DateFormat('MMM dd, yyyy').format(_selectedDate)} at ${slot.time} has been booked.',
              style: AppTextStyles.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            CustomButton(
              label: 'Done',
              onTap: () {
                Navigator.pop(context);
                Navigator.pop(context);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
