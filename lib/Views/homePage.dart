import 'package:flutter/material.dart';
import 'transaksiPage.dart';
import 'akunPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    TransaksiPage(),
    AkunPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepPurple,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long),
            label: 'Transaksi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perlu Tukang'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            "Kategori Jasa",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          // Kategori Jasa
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              KategoriItem(icon: Icons.ac_unit, label: "Servis AC"),
              KategoriItem(icon: Icons.format_paint, label: "Servis Cat"),
              KategoriItem(icon: Icons.videocam, label: "Servis CCTV"),
              KategoriItem(icon: Icons.home_repair_service, label: "Bangunan"),
              KategoriItem(icon: Icons.car_repair, label: "Derek"),
            ],
          ),

          const SizedBox(height: 20),

          const Text(
            "Penyedia Jasa Terdekat",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Card(
            child: ListTile(
              leading: Icon(Icons.laptop_mac, color: Colors.deepPurple),
              title: Text("Servis Laptop Malang"),
              subtitle: Text("Jl. Kawi, Malang"),
            ),
          ),
          Card(
            child: ListTile(
              leading: Icon(Icons.print, color: Colors.deepPurple),
              title: Text("PrintComp"),
              subtitle: Text("Jl. Bondowoso, Malang"),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Artikel Terbaru",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/artikel1.jpg', height: 120, fit: BoxFit.cover),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/artikel2.jpg', height: 120, fit: BoxFit.cover),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.asset('assets/artikel3.jpg', height: 120, fit: BoxFit.cover),
          ),
        ],
      ),
    );
  }
}

class KategoriItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const KategoriItem({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 65,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.deepPurple[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.deepPurple.shade100),
      ),
      child: Column(
        children: [
          Icon(icon, size: 35, color: Colors.deepPurple),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.deepPurple,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
