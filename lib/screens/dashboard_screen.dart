import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool _isWeekly = true;

  Future<void> _konfirmasiKembaliKeLogin() async {
    final bool? keluar = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Keluar'),
        content: const Text('Apakah kamu yakin ingin kembali ke halaman login?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF166534),
              foregroundColor: Colors.white,
            ),
            child: const Text('Ya, Keluar'),
          ),
        ],
      ),
    );

    if (keluar == true && mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  Widget _kartuStat(String judul, String angka, String ket, Color bg, Color fg, IconData ikon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(14)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(judul, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: fg)),
              Text(angka, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: fg)),
              Text(ket, style: TextStyle(fontSize: 11, color: fg)),
            ],
          ),
          CircleAvatar(backgroundColor: Colors.white, child: Icon(ikon, color: fg)),
        ],
      ),
    );
  }

  Widget _itemLog(IconData ikon, Color warna, Color bg, String judul, String sub, String kanan) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
            child: Icon(ikon, color: warna, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(judul, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Text(sub, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
          Text(kanan, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: warna)),
        ],
      ),
    );
  }

  Widget _tabPeriode(String label, bool aktif, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: aktif ? const Color(0xFF16A34A) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 11, color: aktif ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String namaUser =
        (ModalRoute.of(context)?.settings.arguments as String?) ?? 'User';
    final List<double> nilaiGrafik =
    _isWeekly ? [40, 60, 80, 50, 65, 30, 45] : [60, 75, 65, 85, 55, 70, 60];
    const List<String> hari = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF166534)),
          onPressed: _konfirmasiKembaliKeLogin,
        ),
        title: const Text(
          'HIDUP SEHAT',
          style: TextStyle(color: Color(0xFF166534), fontWeight: FontWeight.bold, fontSize: 16),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Color(0xFF166534),
              child: Icon(Icons.person, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Halo, $namaUser!',
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Color(0xFF16A34A)),
            ),
            const SizedBox(height: 4),
            const Text(
              'Your Daily\nWellness Journey\nStarts Here!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1E293B), height: 1.2),
            ),
            const SizedBox(height: 8),
            const Text(
              'Track your progress and hit your goals with personalized insights daily.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/exercise'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF16A34A),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Start New Activity', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: 'Search workouts, plans, articles...',
                hintStyle: const TextStyle(fontSize: 12, color: Colors.grey),
                prefixIcon: const Icon(Icons.search, size: 18),
                filled: true,
                fillColor: const Color(0xFFE2E8F0),
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Daily Progress', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                GestureDetector(
                  onTap: () => Navigator.pushNamed(context, '/exercise'),
                  child: const Text(
                    'View Details',
                    style: TextStyle(fontSize: 12, color: Color(0xFF16A34A), fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _kartuStat('STEPS', '8,452', '+12% vs yesterday', const Color(0xFFFFEDD5), const Color(0xFFEA580C), Icons.directions_walk),
            _kartuStat('CALORIES', '2,340', 'Goal: 2,500 kcal', const Color(0xFFFEE2E2), const Color(0xFFDC2626), Icons.local_fire_department),
            _kartuStat('MINUTES', '48 min', 'Daily Goal Reached!', const Color(0xFFDBEAFE), const Color(0xFF2563EB), Icons.timer),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Activity\nTrend', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          _tabPeriode('Weekly', _isWeekly, () => setState(() => _isWeekly = true)),
                          const SizedBox(width: 6),
                          _tabPeriode('Monthly', !_isWeekly, () => setState(() => _isWeekly = false)),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: List.generate(7, (i) {
                      return Column(
                        children: [
                          Container(
                            width: 24,
                            height: nilaiGrafik[i],
                            decoration: BoxDecoration(
                              color: const Color(0xFF22C55E),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(hari[i], style: const TextStyle(fontSize: 9, color: Colors.grey)),
                        ],
                      );
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text('Recent Logs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            _itemLog(Icons.directions_run, const Color(0xFF16A34A), const Color(0xFFDCFCE7), 'Evening Run', '4.2 km • 32 mins', '+320 kcal'),
            _itemLog(Icons.bedtime, const Color(0xFF7C3AED), const Color(0xFFEDE9FE), 'Deep Sleep', '7h 20m • Good', '88% score'),
            _itemLog(Icons.water_drop, const Color(0xFF0284C7), const Color(0xFFE0F2FE), 'Hydration Target', '1.8L / 2.5L daily', '72% goal'),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF15803D),
        unselectedItemColor: Colors.grey.shade600,
        selectedFontSize: 11,
        unselectedFontSize: 11,
        onTap: (i) {
          if (i == 1) {
            Navigator.pushReplacementNamed(context, '/exercise');
          } else if (i == 2 || i == 3) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(i == 2 ? 'Menu Weather' : 'Menu Schedule')),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_rounded), label: 'Dashboard'),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: 'Exercise'),
          BottomNavigationBarItem(icon: Icon(Icons.cloud_outlined), label: 'Weather'),
          BottomNavigationBarItem(icon: Icon(Icons.calendar_today_outlined), label: 'Schedule'),
        ],
      ),
    );
  }
}