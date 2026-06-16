import 'package:flutter/material.dart';
import 'login_screen.dart';

class DashboardAdmin extends StatelessWidget {
  const DashboardAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Dashboard Admin TPA', 
          style: TextStyle(fontSize: 12, color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 26, 86, 126),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 26, 78, 126),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Icon(Icons.person, size: 50, color: Colors.white),
                  SizedBox(height: 8),
                  Text(
                    'Admin TPA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'admin@example.com',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.dashboard),
              title: const Text('Dashboard'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Manajemen Santri'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.school),
              title: const Text('Manajemen Ustadz'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text('Kurikulum'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.event),
              title: const Text('Event'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.payments),
              title: const Text('Donasi'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.account_balance),
              title: const Text('Biaya Operasional'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Row(
              children: [
                // Kolom 1: Icon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF004D40).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 30,
                    color: Color(0xFF004D40),
                  ),
                ),
                const SizedBox(width: 10),
                // Kolom 2: Text (Judul dan Subjudul)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Assalamualaikum Admin TPA',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF004D40),
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Dashboard untuk admin TPA',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),

          // Card Gambar Santri dengan Alquran
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.fromARGB(255, 26, 78, 126),
                      Color.fromARGB(255, 40, 104, 147),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    // Bagian kiri: Gambar/Ilustrasi
                    Expanded(
                      flex: 2,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(16),
                            bottomLeft: Radius.circular(16),
                          ),
                          color: Colors.white.withOpacity(0.1),
                        ),
                        child: Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Background lingkaran
                              Container(
                                width: 90,
                                height: 90,
                                decoration: BoxDecoration(
                                  color: Colors.white.withOpacity(0.2),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              // Icon Santri
                              const Icon(
                                Icons.person,
                                size: 80,
                                color: Colors.white,
                              ),
                              // Icon Alquran di tangan
                              Positioned(
                                bottom: 15,
                                right: 15,
                                child: Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.menu_book,
                                    size: 18,
                                    color: Color(0xFF004D40),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    // Bagian kanan: Teks
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Santri Belajar Alquran',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Membaca dan menghafal Alquran\nbersama ustadz di TPA',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white70,
                              ),
                            ),
                            SizedBox(height: 8),
                            Chip(
                              label: Text(
                                'Aktif Belajar',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Color(0xFF004D40),
                                ),
                              ),
                              backgroundColor: Colors.white,
                              avatar: Icon(
                                Icons.check_circle,
                                size: 16,
                                color: Color(0xFF004D40),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 8),

          // Grid menu untuk admin - 3 KOLOM
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: GridView.count(
              shrinkWrap: true,
              crossAxisCount: 3, // Diubah menjadi 3 kolom
              crossAxisSpacing: 8, // Jarak antar kolom
              mainAxisSpacing: 8, // Jarak antar baris
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.0, // Membuat card berbentuk persegi
              children: [
                _buildMenuCard(
                  context,
                  'Santri',
                  Icons.people,
                  Colors.blue,
                ),
                _buildMenuCard(
                  context,
                  'Ustadz',
                  Icons.school,
                  Colors.green,
                ),
                _buildMenuCard(
                  context,
                  'Kurikulum',
                  Icons.book,
                  Colors.orange,
                ),
                _buildMenuCard(
                  context,
                  'Event',
                  Icons.event,
                  Colors.purple,
                ),
                _buildMenuCard(
                  context,
                  'Donasi',
                  Icons.payments,
                  Colors.teal,
                ),
                _buildMenuCard(
                  context,
                  'Biaya',
                  Icons.account_balance,
                  Colors.indigo,
                ),
              ],
            ),
          ),
          
          // Tambahkan SizedBox kecil di bagian bawah untuk menghindari overflow
          const SizedBox(height: 10),
        ],
      ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Color color) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Menu $title dalam pengembangan')),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.8),
                color.withOpacity(0.5),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 28, // Ukuran icon diperkecil untuk 3 kolom
                color: Colors.white,
              ),
              const SizedBox(height: 4),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11, // Ukuran font diperkecil
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
}
}