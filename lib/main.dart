import 'package:flutter/material.dart';
import 'package:pertemuan7/model/produk.dart';
import 'package:pertemuan7/screens/halaman_keranjang.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (context) => Keranjang(), child: MyApp()),
  );
}

//material apps
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Salman Aplikasi Belanja', //judul aplikasi
      home: HalamanBelanja(), //pemanggilan tampilan
      debugShowCheckedModeBanner: false,
    );
  }
}

class HalamanBelanja extends StatelessWidget {
  const HalamanBelanja({super.key});

  @override
  Widget build(BuildContext context) {
    List<Produk> produks = [
      Produk('Iphone 14 Pro Max'),
      Produk('Iphone 15 Pro Max'),
      Produk('Iphone 16 Pro Max'),
      Produk('Iphone 17 Pro Max'),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'TOKO IPHONE',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 63, 63, 63),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Consumer<Keranjang>(
              builder: (context, value, child) {
                return Badge(
                  label: Text(value.itemCount.toString()),
                  child: IconButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => HalamanKeranjang(),
                        ),
                      );
                    },
                    icon: Icon(Icons.shopify, color: Colors.blueAccent),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: produks.length,
        itemBuilder: (context, index) {
          var data = produks[index];
          return Card(
            child: ListTile(
              title: Text(data.nama ?? 'Data Tidak Ada'),
              trailing: IconButton(
                onPressed: () {
                  Provider.of<Keranjang>(context, listen: false).add(data);
                },
                icon: Icon(
                  Icons.shopping_cart_checkout,
                  color: Colors.blueAccent,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
