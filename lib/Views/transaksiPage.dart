import 'package:flutter/material.dart';

class TransaksiPage extends StatelessWidget {
  const TransaksiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Transaksi Saya",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView(
          children: const [
            TransaksiCard(
              toko: "Adhi Elektronik",
              status: "Menunggu Konfirmasi",
              tanggal: "3 November 2025",
              icon: Icons.store,
            ),
            TransaksiCard(
              toko: "Danish Jaya Teknik",
              status: "Menunggu Konfirmasi",
              tanggal: "1 November 2025",
              icon: Icons.home_repair_service,
            ),
            TransaksiCard(
              toko: "Free Kode",
              status: "Menunggu Konfirmasi",
              tanggal: "29 Oktober 2025",
              icon: Icons.electrical_services,
            ),
          ],
        ),
      ),
    );
  }
}

class TransaksiCard extends StatelessWidget {
  final String toko;
  final String status;
  final String tanggal;
  final IconData icon;

  const TransaksiCard({
    super.key,
    required this.toko,
    required this.status,
    required this.tanggal,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          radius: 25,
          backgroundColor: Colors.deepPurple,
          child: Icon(icon, color: Colors.white, size: 24),
        ),
        title: Text(
          toko,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(status,
                style: const TextStyle(color: Colors.orange, fontSize: 14)),
            Text(
              tanggal,
              style: const TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded,
            size: 16, color: Colors.grey),
        onTap: () {},
      ),
    );
  }
}
