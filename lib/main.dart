import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // pastikan tambahkan dependency url_launcher di pubspec.yaml

void main() {
  runApp(UMKMApp());
}

class UMKMApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UMKM Elok Mekar Sari',
      theme: ThemeData(primarySwatch: Colors.green),
      home: SafeArea(child: MainPage()),
    );
  }
}

class MainPage extends StatefulWidget {
  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    MarketplacePage(),
    ChatbotPage(),
    FeedbackPage(),
    SosialMediaPage(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('UMKM Elok Mekar Sari'),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Menu dipilih: $value")),
              );
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: "Profil", child: Text("Profil")),
              PopupMenuItem(value: "Pengaturan", child: Text("Pengaturan")),
            ],
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Marketplace"),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: "Chatbot"),
          BottomNavigationBarItem(icon: Icon(Icons.feedback), label: "Feedback"),
          BottomNavigationBarItem(icon: Icon(Icons.share), label: "Sosial"),
        ],
      ),
    );
  }
}

// ================== Halaman ==================

class HomePage extends StatelessWidget {
  final List<Map<String, String>> beritaLinks = [
    {
      "title": "Profil UMKM Elok Mekar Sari",
      "url": "https://elokmekarsariukm.wordpress.com/profile/"
    },
    {
      "title": "Blog UMKM Elok Mekar Sari",
      "url": "https://ukmelokmekarsari.home.blog/"
    },
    {
      "title": "Artikel Innovillage - Smart Farming Jamur Tiram",
      "url": "https://innovillage.id/artikel/pemanfaatan-teknologi-smart-farming-untuk-meningkatkan-efisiensi-budidaya-jamur-di-kelompok-tani-elok-mekar-sari-surabaya"
    },
    {
      "title": "Artikel Jurnal Abdidas",
      "url": "https://www.abdidas.org/index.php/abdidas/article/view/1119"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        Text("Profil UMKM", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        Container(
          margin: EdgeInsets.symmetric(vertical: 10),
          padding: EdgeInsets.all(20),
          color: Colors.green.shade100,
          child: Column(
            children: [
              Text("UMKM Elok Mekar Sari Surabaya"),
              Text("Produk lokal berbasis inovasi lingkungan."),
            ],
          ),
        ),
        ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (ctx) => AlertDialog(
                title: Text("Berita UMKM"),
                content: SingleChildScrollView(
                  child: Column(
                    children: beritaLinks.map((link) {
                      return ListTile(
                        leading: Icon(Icons.article, color: Colors.green),
                        title: Text(link["title"]!),
                        onTap: () async {
                          final Uri uri = Uri.parse(link["url"]!);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri);
                          }
                        },
                      );
                    }).toList(),
                  ),
                ),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Tutup")),
                ],
              ),
            );
          },
          child: Text("Lihat Berita"),
        ),
      ],
    );
  }
}

class MarketplacePage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {"name": "Nugget Lele", "price": "Rp29.000"},
    {"name": "Sempol Jamur Tiram", "price": "Rp7.000"},
    {"name": "Bakso Jamur Tiram", "price": "Rp12.000"},
    {"name": "Siomay Jamur Tiram", "price": "Rp12.000"},
    {"name": "Roti Jamur Tiram", "price": "Rp15.000"},
    {"name": "Abon Jamur Tiram", "price": "Rp25.000"},
    {"name": "Sate Jamur Tiram", "price": "Rp12.000"},
    {"name": "Kripik Jamur Tiram", "price": "Rp20.000"},
    {"name": "Jamu Sinom Jamur Tiram", "price": "Rp6.000"},
    {"name": "Jangkrik Krispi", "price": "Rp15.000"},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      padding: EdgeInsets.all(16),
      children: products.map((product) {
        return ProductCard(product["name"]!, product["price"]!);
      }).toList(),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final String price;
  ProductCard(this.name, this.price);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Icon(Icons.shopping_bag, size: 40, color: Colors.green),
        Text(name, style: TextStyle(fontWeight: FontWeight.bold)),
        Text(price),
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Pesanan $name ditambahkan")),
            );
          },
          child: Text("Pesan"),
        ),
      ]),
    );
  }
}

class ChatbotPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: FloatingActionButton.extended(
        icon: Icon(Icons.chat),
        label: Text("Mulai Chatbot"),
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: Text("Chatbot WhatsApp"),
              content: Text("Integrasi WhatsApp API akan ditambahkan."),
              actions: [
                TextButton(onPressed: () => Navigator.pop(ctx), child: Text("Tutup")),
              ],
            ),
          );
        },
      ),
    );
  }
}

class FeedbackPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Padding(
        padding: EdgeInsets.all(16),
        child: TextField(
          decoration: InputDecoration(border: OutlineInputBorder(), labelText: "Tuliskan keluhan Anda"),
        ),
      ),
      ElevatedButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (ctx) => SimpleDialog(
              title: Text("Konfirmasi"),
              children: [
                SimpleDialogOption(
                  child: Text("Keluhan dikirim"),
                  onPressed: () => Navigator.pop(ctx),
                ),
              ],
            ),
          );
        },
        child: Text("Kirim"),
      ),
    ]);
  }
}

class SosialMediaPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PageView(
      children: [
        Center(child: Text("Instagram Integration")),
        Center(child: Text("Facebook Integration")),
      ],
    );
  }
}
