
import 'package:flutter/material.dart';
// Anasayfa ekranını kullanabilmek için içe aktarır
import 'anasayfa_screen.dart';


class SonucListesiScreen extends StatelessWidget {
  // Gösterilecek sonucu tutan değişken (final = değiştirilemez)
  final String sonuc;

  // Constructor (yapıcı metod) - ekran oluşturulurken 'sonuc' parametresi zorunlu
  const SonucListesiScreen({super.key, required this.sonuc});

  @override
  Widget build(BuildContext context) {
    // Scaffold: Temel ekran yapısını sağlar (AppBar, Body vb.)
    return Scaffold(
      // Üst başlık çubuğu
      appBar: AppBar(
        title: const Text('Sonuçlar'), // Başlık metni
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, // Arka plan rengi
        automaticallyImplyLeading: false, // Geri dön oklarını otomatik gösterme
      ),
      // Ana içerik alanı
      body: Center(
        // Column: Widget'ları dikey olarak sıralar
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // İçeriği dikeyde ortalar
          children: [
            // Yeşil renkte büyük bir onay ikonu
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 20),


            const Text(
              'Hesaplama Sonucu:',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Hesaplama sonucunu büyük mavi rakamlarla gösterir
            Text(
              sonuc, // Constructor'dan gelen sonuç değeri
              style: const TextStyle(fontSize: 48, color: Colors.blue),
            ),
            const SizedBox(height: 40),

            // İkon ve metin içeren yükseltilmiş buton
            ElevatedButton.icon(
              // Butona tıklandığında çalışacak fonksiyon
              onPressed: () {
                // Navigator: Ekranlar arası geçiş yönetimi
                // pushAndRemoveUntil: Yeni ekrana git ve arkadaki tüm ekranları temizle
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const AnasayfaScreen()), // Anasayfaya git
                      (route) => false, // Tüm önceki ekranları temizle (geri dönüş yok)
                );
              },
              icon: const Icon(Icons.home, color: Colors.white), // Ev ikonu
              label: const Text('Anasayfaya Geri Dön', style: TextStyle(color: Colors.white)), // Buton metni
              // Buton stil ayarları
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue, // Mavi arka plan
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}