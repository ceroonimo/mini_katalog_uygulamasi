import 'package:flutter/material.dart';

void main() {
  runApp(const MiniKatalogApp());
}

class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const UrunListesiEkrani(), // 'ı' harfi 'i' yapıldı
    );
  }
}

class Urun {
  final String isim;
  final String aciklama;
  final String fiyat;
  final String gorsel;

  Urun(this.isim, this.aciklama, this.fiyat, this.gorsel);
}

class UrunListesiEkrani extends StatelessWidget {
  const UrunListesiEkrani({super.key});

  @override
  Widget build(BuildContext context) {
    final liste = [
      Urun("iPhone 15 Pro", "Titanyum tasarim, guclu performans.", "75.000 TL", "https://picsum.photos/200"),
      Urun("MacBook Air M2", "Ince, hafif ve cok hizli.", "45.000 TL", "https://picsum.photos/201"),
      Urun("AirPods Max", "Yuksek kaliteli ses deneyimi.", "20.000 TL", "https://picsum.photos/202"),
      Urun("iPad Pro", "Gelecegin bilgisayari simdi daha guclu.", "35.000 TL", "https://picsum.photos/203"),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Mini Katalog")),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 150,
            margin: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blueGrey[100],
              borderRadius: BorderRadius.circular(15),
              image: const DecorationImage(
                image: NetworkImage("https://wantapi.com/assets/banner.png"), 
                fit: BoxFit.cover
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text("Urunlerimiz", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.8
              ),
              itemCount: liste.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => UrunDetayEkrani(urun: liste[index])));
                  },
                  child: Card(
                    elevation: 4,
                    child: Column(
                      children: [
                        Expanded(child: Image.network(liste[index].gorsel, fit: BoxFit.cover)),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(liste[index].isim, style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                        Text(liste[index].fiyat, style: const TextStyle(color: Colors.green)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class UrunDetayEkrani extends StatelessWidget {
  final Urun urun;
  const UrunDetayEkrani({super.key, required this.urun});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(urun.isim)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.network(urun.gorsel, height: 250),
            const SizedBox(height: 20),
            Text(urun.isim, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text(urun.fiyat, style: const TextStyle(fontSize: 20, color: Colors.green)),
            const SizedBox(height: 20),
            Text(urun.aciklama, textAlign: TextAlign.center),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Urun sepete eklendi!")));
                },
                child: const Text("Sepete Ekle"),
              ),
            )
          ],
        ),
      ),
    );
  }
}