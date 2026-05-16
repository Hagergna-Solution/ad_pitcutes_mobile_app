import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/routes/route_names.dart';
import '../../../../core/routes/main_shell.dart';
import '../../../../core/widgets/ad_app_bar.dart';
import '../../../../core/widgets/booking_progress_bar.dart';
import '../../../../core/widgets/primary_button.dart';

enum SlotStatus { available, selected, booked, limited }

class DateSlotSelectionPage extends StatefulWidget {
  const DateSlotSelectionPage({super.key});

  @override
  State<DateSlotSelectionPage> createState() => _DateSlotSelectionPageState();
}

class _DateSlotSelectionPageState extends State<DateSlotSelectionPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  String? _selectedSlot;

  static const _slots = [
    (time: '08:00 AM', status: SlotStatus.available),
    (time: '09:00 AM', status: SlotStatus.selected),
    (time: '10:00 AM', status: SlotStatus.booked),
    (time: '11:00 AM', status: SlotStatus.limited),
    (time: '01:00 PM', status: SlotStatus.available),
    (time: '02:00 PM', status: SlotStatus.available),
    (time: '03:00 PM', status: SlotStatus.booked),
    (time: '04:00 PM', status: SlotStatus.limited),
    (time: '05:00 PM', status: SlotStatus.available),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AdAppBar(title: 'Select Date & Time'),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: const BookingProgressBar(currentStep: 2, totalSteps: 4),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              children: [
                // Calendar
                TableCalendar(
                  firstDay: DateTime.now(),
                  lastDay: DateTime.now().add(const Duration(days: 90)),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) => isSameDay(_selectedDay, day),
                  onDaySelected: (selected, focused) {
                    setState(() {
                      _selectedDay = selected;
                      _focusedDay = focused;
                    });
                  },
                  calendarStyle: CalendarStyle(
                    selectedDecoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primary.withValues(alpha: 0.35),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    todayDecoration: BoxDecoration(
                      color: AppColors.primaryContainer20,
                      shape: BoxShape.circle,
                    ),
                    defaultTextStyle: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    weekendTextStyle: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    selectedTextStyle: const TextStyle(
                      color: AppColors.onPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                    todayTextStyle: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                    outsideDaysVisible: false,
                  ),
                  headerStyle: HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                    titleTextStyle: GoogleFonts.inter(
                      fontWeight: FontWeight.w700,
                      fontSize: 16,
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                    leftChevronIcon: const Icon(
                      Icons.chevron_left,
                      color: AppColors.primary,
                    ),
                    rightChevronIcon: const Icon(
                      Icons.chevron_right,
                      color: AppColors.primary,
                    ),
                  ),
                  daysOfWeekStyle: DaysOfWeekStyle(
                    weekdayStyle: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurfaceVariant,
                    ),
                    weekendStyle: GoogleFonts.inter(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppColors.onSurfaceVariant,
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                Text(
                  'Available Slots',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: AppSpacing.sm),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: AppSpacing.sm,
                    mainAxisSpacing: AppSpacing.sm,
                    childAspectRatio: 2.2,
                  ),
                  itemCount: _slots.length,
                  itemBuilder: (context, index) {
                    final slot = _slots[index];
                    final isSelected = _selectedSlot == slot.time;
                    final isBooked = slot.status == SlotStatus.booked;

                    return GestureDetector(
                      onTap: isBooked
                          ? null
                          : () => setState(() => _selectedSlot = slot.time),
                      child: Opacity(
                        opacity: isBooked ? 0.5 : 1.0,
                        child: Container(
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primary
                                : isBooked
                                ? AppColors.surfaceContainerHighest
                                : AppColors.primaryContainer5,
                            borderRadius: BorderRadius.circular(
                              AppSpacing.radiusMd,
                            ),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.outlineVariant,
                            ),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: AppColors.primary.withValues(
                                        alpha: 0.35,
                                      ),
                                      blurRadius: 12,
                                    ),
                                  ]
                                : null,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                slot.time,
                                style: GoogleFonts.inter(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: isSelected
                                      ? AppColors.onPrimary
                                      : isBooked
                                      ? AppColors.onSurfaceVariant
                                      : AppColors.onSurface,
                                  decoration: isBooked
                                      ? TextDecoration.lineThrough
                                      : null,
                                ),
                              ),
                              if (slot.status == SlotStatus.limited)
                                Text(
                                  '1 Left',
                                  style: GoogleFonts.inter(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.statusOrange,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: StickyBottomBar(
        child: PrimaryButton(
          label: 'Continue',
          onPressed: _selectedSlot != null
              ? () => context.push(
                  '${RouteNames.bookings}/${RouteNames.reviewPayment}',
                )
              : null,
          icon: Icons.arrow_forward,
        ),
      ),
    );
  }
}
