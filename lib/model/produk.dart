import 'package:flutter/material.dart';

class Produk {
  String? nama;
  Produk(this.nama); //construktor pembuatan objek

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is Produk && other.nama == nama;
  }

  @override
  int get hashCode => nama.hashCode;
}

class Keranjang extends ChangeNotifier {
  List<Produk> _items = [];

  List<Produk> get items => _items;

  int get itemCount => _items.length;

  void add(Produk p) {
    _items.add(p);
    notifyListeners(); //memberitahu ui ada perubahan
  }

  void remove(Produk p) {
    _items.remove(p);
    notifyListeners();
  }
}
