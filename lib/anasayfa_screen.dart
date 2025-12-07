import 'package:flutter/material.dart';
import 'hesap_makinesi_screen.dart';
import 'alinacaklar_listesi_screen.dart';

// StatefulWidget: Alt menüde seçili öğe değişeceği için kullanılır
class AnasayfaScreen extends StatefulWidget {
  const AnasayfaScreen({super.key});

  @override
  State<AnasayfaScreen> createState() => _AnasayfaScreenState();
}

class _AnasayfaScreenState extends State<AnasayfaScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('1246706006'),  // Öğrenci numarası
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),

      // Ana ekran içeriği: Ortada hoş geldin mesajı
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home, size: 100, color: Colors.blue[300]),
            const SizedBox(height: 20),
            const Text(
              'Hoş Geldiniz',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Lütfen alt menüden bir seçenek seçin',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),

      // BottomNavigationBar: Ekranın altında gezinme menüsü
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,  // Hangi öğe seçili (vurgulanmış)

        // onTap: Bir öğeye tıklandığında çalışır
        onTap: (index) {
          setState(() {
            _currentIndex = index;  // Seçili öğeyi güncelle
          });

          // index == 0: Çıkış butonuna tıklandı
          if (index == 0) {
            // showDialog: Ekranda bir diyalog (pop-up) gösterir
            showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Çıkış'),
                content: const Text('Uygulamadan çıkmak istediğinize emin misiniz?'),
                actions: [
                  // İptal butonu
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('İptal'),
                  ),
                  // Çıkış butonu
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);  // Diyalogu kapat

                    },
                    child: const Text('Çıkış'),
                  ),
                ],
              ),
            );
          }

          // index == 1: Hesap Makinesi butonuna tıklandı
          else if (index == 1) {
            // Navigator.push: Yeni ekrana git
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HesapMakinesiScreen()),
            );
          }

          // index == 2: Alınacaklar Listesi butonuna tıklandı
          else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AlinacaklarListesiScreen()),
            );
          }
        },

        // Alt menüdeki 3 öğe
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.exit_to_app),    // Çıkış ikonu
            label: 'Çıkış',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate),       // Hesap makinesi ikonu
            label: 'Hesap Makinesi',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),   // Alışveriş sepeti ikonu
            label: 'Alınacaklar',
          ),
        ],
      ),
    );
  }
}