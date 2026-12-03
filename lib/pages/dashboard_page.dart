import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/dashboard_controller.dart';
import '../controllers/rooms_controller.dart';
import '../widgets/simaru_ui.dart';
import 'booking_page.dart';
import 'profile_page.dart';
import 'rooms_page.dart';
import 'schedule_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();
    final AuthController auth = Get.find<AuthController>();

    return Obx(() => Scaffold(
          backgroundColor: SimaruUI.bg,
          body: SafeArea(
            child: IndexedStack(
              index: controller.tabIndex.value,
              children: [
                _homeTab(context, controller, auth),
                const RoomsPage(),
                const BookingPage(),
                const SchedulePage(),
                const ProfilePage(),
              ],
            ),
          ),
          bottomNavigationBar: Container(
            decoration: const BoxDecoration(
              color: SimaruUI.surface,
              border: Border(top: BorderSide(color: SimaruUI.border)),
            ),
            child: BottomNavigationBar(
              currentIndex: controller.tabIndex.value,
              onTap: controller.setTab,
              type: BottomNavigationBarType.fixed,
              backgroundColor: SimaruUI.surface,
              elevation: 0,
              selectedItemColor: SimaruUI.teal,
              unselectedItemColor: SimaruUI.muted,
              selectedFontSize: 12,
              unselectedFontSize: 12,
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Beranda'),
                BottomNavigationBarItem(icon: Icon(Icons.meeting_room_outlined), activeIcon: Icon(Icons.meeting_room), label: 'Ruangan'),
                BottomNavigationBarItem(icon: Icon(Icons.event_note_outlined), activeIcon: Icon(Icons.event_note), label: 'Booking'),
                BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), activeIcon: Icon(Icons.calendar_today), label: 'Jadwal'),
                BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profil'),
              ],
            ),
          ),
        ));
  }

  Widget _homeTab(BuildContext context, DashboardController controller, AuthController auth) {
    final name = (auth.user['name'] ?? auth.user['email'] ?? 'Pengguna').toString();
    final total = controller.totalRuangan.value;
    final avail = controller.ruanganTersedia.value;
    final ratio = total > 0 ? (avail / total).clamp(0.0, 1.0) : 0.0;

    return RefreshIndicator(
      onRefresh: controller.dashboard,
      color: SimaruUI.teal,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('SIMARU', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: SimaruUI.teal, letterSpacing: 1)),
                    const SizedBox(height: 2),
                    Text('Halo, $name', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: SimaruUI.ink), maxLines: 1, overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              IconButton(
                onPressed: controller.isLoading.value ? null : controller.dashboard,
                tooltip: 'Muat ulang ringkasan',
                icon: const Icon(Icons.refresh, color: SimaruUI.ink),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (controller.isLoading.value) SimaruUI.stateBox('Memuat data ringkasan ruangan...', isLoading: true),
          if (controller.errorMessage.isNotEmpty)
            SimaruUI.stateBox(controller.errorMessage.value, actionLabel: 'Coba Lagi', onAction: controller.dashboard, isError: true),
          if (!controller.isLoading.value && controller.errorMessage.isEmpty && total == 0 && controller.totalBooking.value == 0 && controller.totalUser.value == 0)
            SimaruUI.stateBox('Belum ada data ringkasan ruangan.', actionLabel: 'Muat Ulang', onAction: controller.dashboard),
          SimaruUI.card(
            color: SimaruUI.teal,
            borderColor: SimaruUI.teal,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Ketersediaan Ruangan Saat Ini', style: TextStyle(fontSize: 13, color: Color(0xFFD1FAE5), fontWeight: FontWeight.w500)),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text('$avail', style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w800, color: Colors.white)),
                    const SizedBox(width: 6),
                    Text('dari $total ruangan siap dipakai', style: const TextStyle(fontSize: 14, color: Color(0xFFE6FFFA))),
                  ],
                ),
                const SizedBox(height: 14),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: ratio,
                    minHeight: 8,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 44,
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Get.find<RoomsController>().roomFilter.value = 'Tersedia';
                      controller.setTab(1);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: const BorderSide(color: Colors.white54),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Lihat Daftar Ruangan Tersedia'),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(child: _compactStat('Total Booking', '${controller.totalBooking.value}', Icons.event_available_outlined)),
              const SizedBox(width: 12),
              Expanded(child: _compactStat('Total Pengguna', '${controller.totalUser.value}', Icons.group_outlined)),
            ],
          ),
          const SizedBox(height: 20),
          SimaruUI.card(
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Butuh ruang rapat atau lab?', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: SimaruUI.ink)),
                      SizedBox(height: 2),
                      Text('Ajukan pemakaian ruang dengan cepat.', style: TextStyle(fontSize: 13, color: SimaruUI.muted)),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: () => BookingPage.showBookingSheet(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: SimaruUI.ink,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text('Pinjam'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _compactStat(String label, String value, IconData icon) => SimaruUI.card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: SimaruUI.teal),
            const SizedBox(height: 10),
            Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: SimaruUI.ink)),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 13, color: SimaruUI.muted)),
          ],
        ),
      );
}
