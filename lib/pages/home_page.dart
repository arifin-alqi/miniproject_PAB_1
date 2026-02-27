import 'package:flutter/material.dart';
import '../models/transaksi.dart';
import 'form_page.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  List<Transaksi> daftarTransaksi = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Transaksi Gadai",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,),
        ),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),

      body: daftarTransaksi.isEmpty
          ? const Center(
              child: Text(
                "Belum ada transaksi",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: daftarTransaksi.length,
              itemBuilder: (context, index) {
                final transaksi = daftarTransaksi[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(
                            transaksi: transaksi,
                          ),
                        ),
                      );
                    },

                    title: Text(
                      transaksi.nama,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text("Jenis Barang: ${transaksi.jenisBarang}"),
                        Text(
                          "Pinjaman: Rp ${transaksi.pinjaman.toStringAsFixed(0)}",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [

                        /// EDIT
                        IconButton(
                          icon: const Icon(Icons.edit,
                              color: Colors.orange),
                          onPressed: () async {
                            final hasil = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => FormPage(
                                  transaksi: transaksi,
                                ),
                              ),
                            );

                            if (hasil != null) {
                              setState(() {
                                daftarTransaksi[index] = hasil;
                              });
                            }
                          },
                        ),

                        /// DELETE
                        IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.red),
                          onPressed: () {
                            setState(() {
                              daftarTransaksi.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.indigo,
        onPressed: () async {
          final hasil = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const FormPage(),
            ),
          );

          if (hasil != null) {
            setState(() {
              daftarTransaksi.add(hasil);
            });
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}