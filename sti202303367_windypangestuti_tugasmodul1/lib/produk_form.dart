import 'package:flutter/material.dart';

class ProdukForm extends StatefulWidget {
  const ProdukForm({super.key});

  @override
  State<ProdukForm> createState() => _ProdukFormState();
}

class _ProdukFormState extends State<ProdukForm> {
  final _kodeController = TextEditingController();
  final _namaController = TextEditingController();
  final _hargaController = TextEditingController();

  _textboxKodeProduk() {
    return TextField(
      controller: _kodeController,
      decoration: const InputDecoration(labelText: 'Kode Produk'),
    );
  }

  _textboxNamaProduk() {
    return TextField(
      controller: _namaController,
      decoration: const InputDecoration(labelText: 'Nama Produk'),
    );
  }

  _textboxHargaProduk() {
    return TextField(
      controller: _hargaController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(labelText: 'Harga'),
    );
  }

  _tombolSimpan() {
    return ElevatedButton(
      onPressed: () {
        final kode = _kodeController.text;
        final nama = _namaController.text;
        final harga = _hargaController.text;
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Data Produk'),
            content: Text('Kode: $kode\nNama: $nama\nHarga: $harga'),
            actions: [
              TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'))
            ],
          ),
        );
      },
      child: const Text('Simpan'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Form Produk')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _textboxKodeProduk(),
            _textboxNamaProduk(),
            _textboxHargaProduk(),
            const SizedBox(height: 20),
            _tombolSimpan(),
          ],
        ),
      ),
    );
  }
}
