import 'package:flutter/material.dart';
import 'package:pertemuan6/widgets/listview.dart';
import 'package:pertemuan6/widgets/gridview.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Tere Liye Books'),
          backgroundColor: const Color(0xFFF8B5CC),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'ListView'),
              Tab(icon: Icon(Icons.grid_on), text: 'GridView'),
            ],
          ),
        ),
        body: TabBarView(
          children: [buildListView(context), buildGridView(context)],
        ),
      ),
    );
  }
}
