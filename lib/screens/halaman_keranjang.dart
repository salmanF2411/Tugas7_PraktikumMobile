import 'package:flutter/material.dart';
import 'package:pertemuan7/model/produk.dart';
import 'package:provider/provider.dart';

class HalamanKeranjang extends StatelessWidget {
  const HalamanKeranjang({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'KERANJANG  BELANJA',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 49, 49, 49),
      ),
      body: Consumer<Keranjang>(
        builder: (BuildContext context, Keranjang value, Widget? child) {
          // ada 2 kemungkinan
          //data kosong
          if (value.items.isEmpty) {
            return Center(child: Text('Data Kosong'));
          }
          // ada data
          return ListView.builder(
            itemCount: value.items.length,
            itemBuilder: (context, index) {
              var data = value.items[index];
              return Card(
                child: ListTile(
                  title: Text(data.nama ?? 'Data Tidak Ada'),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      Provider.of<Keranjang>(
                        context,
                        listen: false,
                      ).remove(data);
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
