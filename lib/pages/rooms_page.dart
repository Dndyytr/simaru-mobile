import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/dashboard_controller.dart';
import '../controllers/rooms_controller.dart';
import '../widgets/simaru_ui.dart';
import 'booking_page.dart';

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final RoomsController controller = Get.find<RoomsController>();

    return Obx(() {
      final items = controller.filteredRooms;
      return ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SimaruUI.header('Daftar Ruangan', 'Cek ketersediaan dan fasilitas ruangan'),
          const SizedBox(height: 14),
          TextField(
            onChanged: (v) => controller.roomQuery.value = v,
            decoration: InputDecoration(
              hintText: 'Cari nama atau gedung ruangan...',
              prefixIcon: const Icon(Icons.search, color: SimaruUI.muted),
              filled: true,
              fillColor: SimaruUI.surface,
              contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
              enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: SimaruUI.border)),
              focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: SimaruUI.teal, width: 1.5)),
            ),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: ['Semua', 'Tersedia', 'Digunakan'].map((f) {
              final selected = controller.roomFilter.value == f;
              return ChoiceChip(
                label: Text(f),
                selected: selected,
                showCheckmark: false,
                onSelected: (_) => controller.roomFilter.value = f,
                selectedColor: SimaruUI.teal,
                backgroundColor: SimaruUI.surface,
                side: BorderSide(color: selected ? SimaruUI.teal : SimaruUI.border),
                labelStyle: TextStyle(color: selected ? SimaruUI.bg : SimaruUI.ink, fontWeight: FontWeight.w600),
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          if (items.isEmpty)
            SimaruUI.stateBox(
              'Tidak ada ruangan yang cocok dengan filter saat ini.',
              actionLabel: 'Reset Filter',
              onAction: controller.resetFilter,
            ),
          ...items.map((r) {
            final isFree = r['tersedia'] == true;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SimaruUI.card(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(child: Text(r['nama'].toString(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: SimaruUI.ink))),
                        SimaruUI.badge(isFree ? 'Tersedia' : 'Digunakan', isFree ? SimaruUI.green : SimaruUI.amber),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text('${r['lokasi']} • Kapasitas ${r['kapasitas']} orang', style: const TextStyle(fontSize: 13, color: SimaruUI.muted)),
                    const SizedBox(height: 4),
                    Text('Fasilitas: ${r['fasilitas']}', style: const TextStyle(fontSize: 13, color: SimaruUI.ink)),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 44,
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isFree
                            ? () => BookingPage.showBookingSheet(context, initialRoom: r['nama'].toString())
                            : () => Get.find<DashboardController>().setTab(3),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isFree ? SimaruUI.teal : SimaruUI.ink,
                          foregroundColor: isFree ? Colors.white : Colors.white,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: Text(isFree ? 'Ajukan Ruangan Ini' : 'Cek Jadwal Pemakaian'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      );
    });
  }
}
