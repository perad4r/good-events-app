import 'package:sukientotapp/core/utils/import/global.dart';
import 'package:sukientotapp/features/partner/bottom_navigation/controller.dart';
import 'package:sukientotapp/features/partner/home/controller.dart';
import 'package:sukientotapp/features/partner/show/controller.dart';

/// "Order status": one card per stage of a show, plus the calendar.
class OrderStatusPanel extends StatelessWidget {
  final PartnerHomeController controller;

  const OrderStatusPanel({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final navController = Get.find<PartnerBottomNavigationController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(title: 'order_status'.tr),
        const SizedBox(height: 14),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: _StatusCard(
                icon: FIcons.calendarPlus,
                label: 'take_order'.tr,
                count: controller.newBillCount,
                onTap: () => navController.setIndex(
                  2,
                  billCount: int.tryParse(controller.newBillCount.value),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatusCard(
                icon: FIcons.calendarClock,
                label: 'waiting_client_confirm'.tr,
                count: controller.waitingBillCount,
                onTap: () =>
                    navController.setIndex(1, setTab: ShowController.newTab),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatusCard(
                icon: FIcons.calendarCheck2,
                label: 'booked_shows'.tr,
                count: controller.bookedBillCount,
                onTap: () =>
                    navController.setIndex(1, setTab: ShowController.bookedTab),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatusCard(
                icon: FIcons.calendarRange,
                label: 'upcomings'.tr,
                count: controller.upcomingBillCount,
                onTap: () => navController.setIndex(
                  1,
                  setTab: ShowController.upcomingTab,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        _CalendarCard(
          count: controller.calendarBillCount,
          onTap: () => Get.toNamed(Routes.partnerShowCalendar),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(FIcons.calendarCheck, size: 26, color: AppColors.primary),
            const SizedBox(width: 10),
            Container(
              width: 1,
              height: 24,
              color: context.fTheme.colors.border,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: context.typography.xl.copyWith(
                  fontWeight: FontWeight.w700,
                  color: context.fTheme.colors.foreground,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(height: 1, color: context.fTheme.colors.border),
            Container(width: 56, height: 2, color: AppColors.primary),
          ],
        ),
      ],
    );
  }
}

BoxDecoration _cardDecoration() {
  return BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(16),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withValues(alpha: 0.06),
        blurRadius: 12,
        offset: const Offset(0, 4),
      ),
    ],
  );
}

class _IconTile extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _IconTile({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }
}

class _CountPill extends StatelessWidget {
  final RxString count;
  final Color color;

  const _CountPill({required this.count, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minWidth: 44),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Obx(
        () => Text(
          count.value,
          textAlign: TextAlign.center,
          style: context.typography.lg.copyWith(
            color: color,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final RxString count;
  final VoidCallback onTap;

  const _StatusCard({
    required this.icon,
    required this.label,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.fromLTRB(4, 10, 4, 12),
        decoration: _cardDecoration(),
        child: Column(
          children: [
            _IconTile(icon: icon, color: AppColors.primary),
            const SizedBox(height: 8),
            // Two lines are always reserved so the counts line up.
            SizedBox(
              height: 36,
              child: Center(
                child: Text(
                  label,
                  maxLines: 2,
                  textAlign: TextAlign.center,
                  overflow: TextOverflow.ellipsis,
                  style: context.typography.xs.copyWith(
                    color: context.fTheme.colors.foreground,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 6),
            _CountPill(count: count, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}

class _CalendarCard extends StatelessWidget {
  final RxString count;
  final VoidCallback onTap;

  const _CalendarCard({required this.count, required this.onTap});

  @override
  Widget build(BuildContext context) {
    const color = Color(0xFF3B82F6);
    final lineColor = context.fTheme.colors.border;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        decoration: _cardDecoration(),
        child: Column(
          children: [
            const _IconTile(icon: FIcons.calendarDays, color: color),
            const SizedBox(height: 8),
            Text(
              'calendar'.tr,
              style: context.typography.base.copyWith(
                color: context.fTheme.colors.foreground,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(child: Container(height: 1, color: lineColor)),
                const SizedBox(width: 12),
                _CountPill(count: count, color: color),
                const SizedBox(width: 12),
                Expanded(child: Container(height: 1, color: lineColor)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
