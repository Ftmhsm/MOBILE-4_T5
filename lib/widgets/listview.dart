import 'package:flutter/material.dart';
import 'package:pertemuan6/models/buku.dart';
import 'package:pertemuan6/screens/detail_page.dart';

Widget buildListView(BuildContext context) {
  Buku data = Buku();

  return ListView.builder(
    itemCount: data.dataBuku.length,
    itemBuilder: (context, index) {
      final item = data.dataBuku[index];

      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: ListTile(
          leading: Image.network(
            item['gambar']!,
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(item['judul']!),

          // ---- FITUR KLIK ----
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailPage(buku: item)),
            );
          },
        ),
      );
    },
  );
}
