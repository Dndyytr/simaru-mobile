import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/schedule_controller.dart';
import '../widgets/simaru_ui.dart';
import 'booking_page.dart';

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ScheduleController controller = Get.find<ScheduleController>();

    return Obx(() {
      final items = controller.filteredSchedules;
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SimaruUI.header('Jadwal Ruangan', 'Agenda pemakaian ruangan mingguan'),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: ScheduleController.days.map((d) {
                final selected = controller.selectedDay.value == d;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: SizedBox(
                    height: 44,
                    child: OutlinedButton(
                      onPressed: () => controller.selectedDay.value = d,
                      style: OutlinedButton.styleFrom(
                        backgroundColor: selected ? SimaruUI.teal : SimaruUI.surface,
                        foregroundColor: selected ? Colors.white : SimaruUI.ink,
                        side: BorderSide(color: selected ? SimaruUI.teal : SimaruUI.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      child: Text(d),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          if (items.isEmpty)
            SimaruUI.stateBox(
              'Belum ada jadwal pemakaian tercatat pada hari ${controller.selectedDay.value}.',
              actionLabel: 'Ajukan Peminjaman',
              onAction: () => BookingPage.showBookingSheet(context),
            ),
          ...items.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SimaruUI.card(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(color: SimaruUI.bg, borderRadius: BorderRadius.circular(8), border: Border.all(color: SimaruUI.border)),
                        child: Text(s['jam'] ?? '-', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: SimaruUI.teal)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(s['ruangan'] ?? '-', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: SimaruUI.ink)),
                            const SizedBox(height: 2),
                            Text(s['kegiatan'] ?? '-', style: const TextStyle(fontSize: 14, color: SimaruUI.ink)),
                            const SizedBox(height: 2),
                            Text('Penanggung jawab: ${s['unit']}', style: const TextStyle(fontSize: 12, color: SimaruUI.muted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      );
    });
  }
}
