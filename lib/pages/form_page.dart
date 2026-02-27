import 'package:flutter/material.dart';
import '../models/transaksi.dart';

class FormPage extends StatefulWidget {
  final Transaksi? transaksi;

  const FormPage({super.key, this.transaksi});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  final TextEditingController namaController = TextEditingController();
  final TextEditingController noHpController = TextEditingController();
  final TextEditingController jenisController = TextEditingController();
  final TextEditingController deskripsiController = TextEditingController();
  final TextEditingController nilaiController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.transaksi != null) {
      namaController.text = widget.transaksi!.nama;
      noHpController.text = widget.transaksi!.noHp;
      jenisController.text = widget.transaksi!.jenisBarang;
      deskripsiController.text = widget.transaksi!.deskripsi;
      nilaiController.text = widget.transaksi!.nilaiTaksiran.toString();
    }
  }

  void simpanData() {
    if (namaController.text.isEmpty ||
        noHpController.text.isEmpty ||
        jenisController.text.isEmpty ||
        deskripsiController.text.isEmpty ||
        nilaiController.text.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua field harus diisi!"),
          backgroundColor: Colors.red,
        ),
      );

      return;
    }

    double nilaiTaksiran = double.tryParse(nilaiController.text) ?? 0;

    if (nilaiTaksiran <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Nilai taksiran harus lebih dari 0"),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    double pinjaman = nilaiTaksiran * 0.7;

    Transaksi transaksiBaru = Transaksi(
      nama: namaController.text,
      noHp: noHpController.text,
      jenisBarang: jenisController.text,
      deskripsi: deskripsiController.text,
      nilaiTaksiran: nilaiTaksiran,
      pinjaman: pinjaman,
    );

    Navigator.pop(context, transaksiBaru);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.transaksi == null
              ? "Tambah Transaksi"
              : "Edit Transaksi",
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white,),
          
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama Nasabah",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: noHpController,
              decoration: const InputDecoration(
                labelText: "Nomor HP",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 15),
            TextField(
              controller: jenisController,
              decoration: const InputDecoration(
                labelText: "Jenis Barang",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: deskripsiController,
              decoration: const InputDecoration(
                labelText: "Deskripsi Barang",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: nilaiController,
              decoration: const InputDecoration(
                labelText: "Nilai Taksiran",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: simpanData,
                child: const Text(
                  "Simpan Transaksi",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}