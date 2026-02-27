import 'package:flutter/material.dart';
import '../models/transaksi.dart';

class DetailPage extends StatelessWidget {
  final Transaksi transaksi;

  const DetailPage({super.key, required this.transaksi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Detail Transaksi",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            detailItem("Nama Nasabah", transaksi.nama),
            detailItem("Nomor HP", transaksi.noHp),
            detailItem("Jenis Barang", transaksi.jenisBarang),
            detailItem("Deskripsi Barang", transaksi.deskripsi),
            detailItem(
              "Nilai Taksiran",
              "Rp ${transaksi.nilaiTaksiran.toStringAsFixed(0)}",
            ),
            detailItem(
              "Pinjaman Diberikan",
              "Rp ${transaksi.pinjaman.toStringAsFixed(0)}",
            ),
          ],
        ),
      ),
    );
  }

  Widget detailItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}