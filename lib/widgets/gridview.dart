import 'package:flutter/material.dart';
import 'package:pertemuan6/models/buku.dart';
import 'package:pertemuan6/screens/detail_page.dart';

Widget buildGridView(BuildContext context) {
  Buku data = Buku();

  return GridView.builder(
    itemCount: data.dataBuku.length,
    padding: const EdgeInsets.all(10),
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 15,
    ),
    itemBuilder: (context, index) {
      final item = data.dataBuku[index];

      return InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => DetailPage(buku: item)),
          );
        },
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(item['gambar']!, fit: BoxFit.cover),
              ),
              Text(item['judul']!, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    },
  );
}
