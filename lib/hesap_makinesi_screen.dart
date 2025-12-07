import 'package:flutter/material.dart';
import 'sonuc_listesi_screen.dart';


// Hesap makinesi sürekli değiştiği için statefulwidget kullanırız
class HesapMakinesiScreen extends StatefulWidget {
  const HesapMakinesiScreen({super.key});

  @override
  State<HesapMakinesiScreen> createState() => _HesapMakinesiScreenState();
}

// State sınıfı: Widget'ın durumunu yönetir
class _HesapMakinesiScreenState extends State<HesapMakinesiScreen> {
  // Hesap makinesinin durumunu tutan değişkenler
  String _display = '0';           // Ekranda görünen değer
  String _currentNumber = '';      // Şu an yazılan sayı
  String _operation = '';          // Seçilen işlem (+, -, ×, ÷)
  double _firstNumber = 0;         // İlk girilen sayı
  bool _isNewCalculation = true;   // Yeni hesaplama mı başlıyor?

  // Butona basıldığında çalışan ana fonksiyon
  void _onButtonPressed(String value) {
    setState(() {  // setState: Ekranı yeniden çizer

      // 'C' tuşu: Tüm değerleri sıfırla
      if (value == 'C') {
        _display = '0';
        _currentNumber = '';
        _operation = '';
        _firstNumber = 0;
        _isNewCalculation = true;
      }

      // '=' tuşu: Hesaplamayı yap
      else if (value == '=') {
        if (_operation.isNotEmpty && _currentNumber.isNotEmpty) {
          double secondNumber = double.parse(_currentNumber);
          double result = 0;

          // İşlem türüne göre hesaplama yap
          switch (_operation) {
            case '+':
              result = _firstNumber + secondNumber;
              break;
            case '-':
              result = _firstNumber - secondNumber;
              break;
            case '×':
              result = _firstNumber * secondNumber;
              break;
            case '÷':
            // Sıfıra bölme kontrolü
              result = secondNumber != 0 ? _firstNumber / secondNumber : 0;
              break;
          }

          _display = result.toString();
          _currentNumber = '';
          _operation = '';
          _firstNumber = 0;
          _isNewCalculation = true;
        }
      }

      // İşlem tuşları (+, -, ×, ÷)
      else if (['+', '-', '×', '÷'].contains(value)) {
        if (_currentNumber.isNotEmpty) {
          _firstNumber = double.parse(_currentNumber);  // İlk sayıyı kaydet
          _operation = value;                           // İşlemi kaydet
          _currentNumber = '';                          // Yeni sayı için temizle
          _display = _firstNumber.toString();
        }
      }

      // Rakam tuşları (0-9)
      else {
        if (_isNewCalculation) {
          _currentNumber = value;          // Yeni hesaplama ise direkt yaz
          _isNewCalculation = false;
        } else {
          _currentNumber += value;         // Mevcut sayıya ekle
        }
        _display = _currentNumber;
      }
    });
  }

  // Hesap makinesi butonlarını oluşturan fonksiyon
  Widget _buildButton(String text, {Color? color}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _onButtonPressed(text),  // Butona basınca fonksiyonu çağır
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Colors.grey[300],  // Renk yoksa gri
            padding: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              color: color != null ? Colors.white : Colors.black,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hesap Makinesi'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          // Üst kısım: Sonuç ekranı (flex: 2 = diğerlerinden daha az yer kaplar)
          Expanded(
            flex: 2,
            child: Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.bottomRight,  // Sağ alt köşeye hizala
              child: Text(
                _display,  // Hesaplama sonucunu göster
                style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          // Orta kısım: Hesap makinesi butonları (flex: 5 = daha çok yer kaplar)
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Her satır 4 buton içerir
                Row(
                  children: [
                    _buildButton('7'),
                    _buildButton('8'),
                    _buildButton('9'),
                    _buildButton('÷', color: Colors.orange),  // İşlem tuşları turuncu
                  ],
                ),
                Row(
                  children: [
                    _buildButton('4'),
                    _buildButton('5'),
                    _buildButton('6'),
                    _buildButton('×', color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('1'),
                    _buildButton('2'),
                    _buildButton('3'),
                    _buildButton('-', color: Colors.orange),
                  ],
                ),
                Row(
                  children: [
                    _buildButton('C', color: Colors.red),     // Temizle tuşu kırmızı
                    _buildButton('0'),
                    _buildButton('=', color: Colors.green),   // Eşittir tuşu yeşil
                    _buildButton('+', color: Colors.orange),
                  ],
                ),
              ],
            ),
          ),

          // Alt kısım: Sonuçları aktar butonu
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                // Navigator.push: Yeni ekrana git (sonuç ekranına)
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Mevcut sonucu (_display) sonuç ekranına gönder
                    builder: (context) => SonucListesiScreen(sonuc: _display),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              child: const Text(
                'Sonuçları Aktar',
                style: TextStyle(fontSize: 18, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}