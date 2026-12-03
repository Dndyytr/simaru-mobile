import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/profile_controller.dart';
import '../widgets/simaru_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final ProfileController controller = Get.find<ProfileController>();

    return Obx(() {
      final u = controller.user;
      final name = (u['name'] ?? 'Pengguna SIMARU').toString();
      final email = (u['email'] ?? 'Belum tersedia').toString();
      final userId = (u['id'] ?? '-').toString();
      final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : 'U';

      return RefreshIndicator(
        onRefresh: controller.fetchProfile,
        color: SimaruUI.teal,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Row(
              children: [
                Expanded(child: SimaruUI.header('Profil Akun', 'Informasi akun dan akses ruangan')),
                IconButton(
                  onPressed: controller.isLoading.value ? null : controller.fetchProfile,
                  tooltip: 'Muat ulang profil',
                  icon: const Icon(Icons.refresh, color: SimaruUI.ink),
                ),
              ],
            ),
            const SizedBox(height: 14),
            if (controller.isLoading.value) SimaruUI.stateBox('Memuat profil pengguna...', isLoading: true),
            if (controller.errorMessage.isNotEmpty)
              SimaruUI.stateBox(controller.errorMessage.value, actionLabel: 'Coba Lagi', onAction: controller.fetchProfile, isError: true),
            SimaruUI.card(
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: SimaruUI.teal,
                    child: Text(initial, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: SimaruUI.ink)),
                        const SizedBox(height: 2),
                        Text(email, style: const TextStyle(fontSize: 14, color: SimaruUI.muted)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SimaruUI.card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Informasi Akun', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: SimaruUI.teal)),
                  const SizedBox(height: 10),
                  _infoRow('ID Pengguna', userId),
                  _infoRow('Nama Lengkap', name),
                  _infoRow('Alamat Email', email),
                  const Divider(height: 24, color: SimaruUI.border),
                  const Text('Detail Akses', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: SimaruUI.teal)),
                  const SizedBox(height: 10),
                  _infoRow('Unit / Bagian', (u['department'] ?? 'Administrasi Sarana Prasarana').toString()),
                  _infoRow('Peran Akses', (u['role'] ?? 'Peminjam Ruangan').toString()),
                  _infoRow('Kuota Aktif', 'Maksimal 3 pengajuan aktif'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 48,
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: controller.isLoading.value ? null : controller.logout,
                icon: const Icon(Icons.logout),
                label: const Text('Keluar Akun'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: SimaruUI.red,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _infoRow(String label, String value) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(
          children: [
            Expanded(flex: 2, child: Text(label, style: const TextStyle(fontSize: 13, color: SimaruUI.muted))),
            Expanded(flex: 3, child: Text(value, textAlign: TextAlign.right, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: SimaruUI.ink))),
          ],
        ),
      );
}
