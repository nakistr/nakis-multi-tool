// Gerekli paketleri içe aktarır
import 'package:flutter/material.dart';
import 'alinacaklar_listesi.dart';      // Ürün modeli sınıfı
import 'anasayfa_screen.dart';           // Anasayfa ekranı

// StatefulWidget: Arama, filtreleme gibi dinamik işlemler olduğu için
class AlinacaklarListesiScreen extends StatefulWidget {
  const AlinacaklarListesiScreen({super.key});

  @override
  State<AlinacaklarListesiScreen> createState() => _AlinacaklarListesiScreenState();
}

// State sınıfı: Widget'ın durumunu ve mantığını yönetir
class _AlinacaklarListesiScreenState extends State<AlinacaklarListesiScreen> {

  // Ana ürün listesi - final olduğu için değiştirilemez
  final List<AlinacaklarListesi> _items = [
    AlinacaklarListesi(ad: 'Kahve', adet: 2),
    AlinacaklarListesi(ad: 'Çay', adet: 3),
    AlinacaklarListesi(ad: 'Ayran', adet: 5),
    AlinacaklarListesi(ad: 'Soda', adet: 4),
    AlinacaklarListesi(ad: 'Gazoz', adet: 6),
    AlinacaklarListesi(ad: 'Oralet', adet: 2),
  ];

  // Arama sonuçlarını tutan filtrelenmiş liste
  List<AlinacaklarListesi> _filteredItems = [];

  // Arama modu açık mı? (true = arama kutusu görünür)
  bool _isSearching = false;

  // Arama kutusundaki metni kontrol eden controller
  final TextEditingController _searchController = TextEditingController();

  // initState: Widget oluşturulduğunda ilk çalışan metod
  @override
  void initState() {
    super.initState();
    _filteredItems = _items;  // Başlangıçta tüm ürünleri göster
  }

  // Arama fonksiyonu: Kullanıcının yazdığı metne göre listeyi filtreler
  void _filterItems(String query) {
    setState(() {  // Ekranı güncelle
      if (query.isEmpty) {
        // Arama kutusu boşsa tüm listeyi göster
        _filteredItems = _items;
      } else {
        // where(): Koşula uyan öğeleri seç
        // toLowerCase(): Büyük/küçük harf duyarsız arama yap
        // contains(): İçinde geçen öğeleri bul
        _filteredItems = _items
            .where((item) => item.ad.toLowerCase().contains(query.toLowerCase()))
            .toList();  // Sonucu listeye çevir
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar: Üst başlık çubuğu
      appBar: AppBar(
        // title: Arama moduna göre değişir
        title: _isSearching
            ? TextField(  // Arama modu AÇIK: Metin giriş kutusu göster
          controller: _searchController,  // Kontrol edici bağla
          decoration: const InputDecoration(
            hintText: 'Ara...',  // Yer tutucu metin
            border: InputBorder.none,  // Çerçeve gösterme
            hintStyle: TextStyle(color: Colors.white70),  // Yer tutucu rengi
          ),
          style: const TextStyle(color: Colors.white),  // Yazı rengi beyaz
          onChanged: _filterItems,  // Her harf değişiminde filtrele
        )
            : const Text('Alınacaklar Listesi'),  // Arama modu KAPALI: Normal başlık

        backgroundColor: Theme.of(context).colorScheme.inversePrimary,  // Tema rengini kullan

        // actions: AppBar'ın sağ tarafındaki butonlar
        actions: [
          IconButton(
            // Arama moduna göre ikon değişir
            icon: Icon(_isSearching ? Icons.close : Icons.search),  // X veya Arama ikonu

            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;  // Arama modunu tersine çevir (aç/kapat)

                if (!_isSearching) {
                  // Arama modu kapatıldıysa
                  _searchController.clear();   // Arama kutusunu temizle
                  _filteredItems = _items;     // Tüm listeyi yeniden göster
                }
              });
            },
          ),
        ],
      ),

      // body: Ana içerik alanı
      // ListView.builder: Performanslı liste oluşturur (sadece görünenleri render eder)
      body: ListView.builder(
        padding: const EdgeInsets.all(8),  // Liste çevresine 8 piksel boşluk
        itemCount: _filteredItems.length,  // Kaç öğe gösterileceği

        // itemBuilder: Her liste öğesi için çalışır
        itemBuilder: (context, index) {
          final item = _filteredItems[index];  // İlgili ürünü al

          // Card: Gölgeli kart görünümü
          return Card(
            elevation: 4,  // Gölge yüksekliği (derinlik efekti)
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),  // Dış boşluklar

            // ListTile: Standart liste öğesi yapısı (sol ikon, başlık, alt başlık, sağ ikon)
            child: ListTile(
              // leading: Sol taraftaki widget
              leading: CircleAvatar(
                backgroundColor: Colors.blue,  // Mavi daire arka plan
                child: Text(
                  item.adet.toString(),  // Ürün adetini göster
                  style: const TextStyle(color: Colors.white),  // Beyaz yazı
                ),
              ),

              // title: Ana başlık (ürün adı)
              title: Text(
                item.ad,  // Örn: "Kahve"
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              // subtitle: Alt başlık (adet bilgisi)
              subtitle: Text('Adet: ${item.adet}'),  // Örn: "Adet: 2"

              // trailing: Sağ taraftaki widget
              trailing: const Icon(Icons.shopping_bag, color: Colors.blue),  // Alışveriş çantası ikonu
            ),
          );
        },
      ),

      // FloatingActionButton.extended: Sağ altta yüzen genişletilmiş buton
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigator.pushAndRemoveUntil: Yeni ekrana git ve tüm geçmişi temizle
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => const AnasayfaScreen()),  // Anasayfaya git
                (route) => false,  // Tüm önceki ekranları sil (geri tuşu çalışmaz)
          );
        },
        icon: const Icon(Icons.home),  // Ev ikonu
        label: const Text('Anasayfa'),  // Buton yazısı
        backgroundColor: Colors.blue,  // Mavi arka plan
      ),
    );
  }
}