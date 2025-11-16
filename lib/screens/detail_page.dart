import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final Map<String, String> buku;

  const DetailPage({super.key, required this.buku});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(buku['judul']!),
        backgroundColor: const Color(0xFFF8B5CC),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),

            // Gambar kecil di tengah
            Center(
              child: SizedBox(
                width: 200,
                child: Image.network(buku['gambar']!, fit: BoxFit.contain),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              buku['judul']!,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
