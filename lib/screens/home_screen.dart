import 'package:flutter/material.dart';
import 'package:jojo/screens/detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
final List<Map<String, dynamic>> products = [
  {
    'title': 'Smartphone - Samsung Galaxy S24',
    'image': 'https://picsum.photos/id/237/400/250',
    'desc': 'Samsung Galaxy S24 hadir dengan performa tinggi dan layar AMOLED 120Hz.'
  },
  {
    'title': 'Smartphone - iPhone 15 Pro',
    'image': 'https://picsum.photos/id/1025/400/250',
    'desc': 'iPhone 15 Pro dilengkapi chip A17 Pro dan desain titanium yang ringan.'
  },
  {
    'title': 'Television - LG OLED C3',
    'image': 'https://picsum.photos/id/1003/400/250',
    'desc': 'TV LG OLED C3 menampilkan gambar super tajam dengan teknologi Dolby Vision.'
  },
  {
    'title': 'Laptop - ASUS Zenbook 14',
    'image': 'https://picsum.photos/id/1000/400/250',
    'desc': 'ASUS Zenbook 14 memiliki desain tipis, ringan, dan daya tahan baterai tinggi.'
  },
  {
    'title': 'Smartphone - Xiaomi 14',
    'image': 'https://picsum.photos/id/1015/400/250',
    'desc': 'Xiaomi 14 menawarkan performa luar biasa dengan kamera Leica dan Snapdragon 8 Gen 3.'
  },
];


    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Produk Kami",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(products[index]['image']),
            ),
            title: Text(products[index]['title']),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailScreen(
                    productTitle: products[index]['title'],
                    productImage: products[index]['image'],
                    productDesc: products[index]['desc'],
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
