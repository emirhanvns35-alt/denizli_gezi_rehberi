// Flutter'ın arayüz (UI) kütüphanesini projeme dahil ediyorum.
// Material tasarım bileşenlerini (buton, yazı, renk vs.) kullanabilmek için bu şart.
import 'package:flutter/material.dart';

// Kendi oluşturduğum ana sayfa ekranını buraya import ediyorum.
// Bu dosya screens klasörünün içinde, o yüzden yolunu böyle verdim.
import 'screens/ana_sayfa.dart';

// Uygulamanın başladığı yer burası. Her Dart programı main() ile başlar.
// runApp diyerek kendi yazdığım EgeKesfiApp widget'ını çalıştırıyorum.
void main() {
  runApp(const EgeKesfiApp());
}

// Uygulamanın ana iskeleti olan widget. StatelessWidget kullandım
// çünkü bu widget'ın içinde değişen bir durum (state) yok,
// sadece tema ayarlarını ve ilk açılacak sayfayı belirliyorum.
class EgeKesfiApp extends StatelessWidget {
  const EgeKesfiApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp, Flutter'da her uygulamanın temelini oluşturan widget.
    // Tema, başlık, ilk sayfa gibi genel ayarları buradan yapıyorum.
    return MaterialApp(
      // Tarayıcı sekmesinde görünen uygulama başlığı
      title: 'Neon Denizli Rehberi',

      // Sağ üst köşedeki "debug" şeridini kapatıyorum, daha temiz görünsün diye
      debugShowCheckedModeBanner: false,

      // Uygulamayı tamamen karanlık (dark) modda çalıştırıyorum.
      // Siberpunk temasına uygun olsun diye bunu tercih ettim.
      themeMode: ThemeMode.dark,

      // Karanlık temanın detaylarını burada ayarlıyorum
      darkTheme: ThemeData(
        // Genel parlaklığı karanlık yapıyorum
        brightness: Brightness.dark,

        // Tüm sayfaların arkaplan rengini çok koyu lacivert yapıyorum (0xFF0D0D12)
        // Bu renk siberpunk hissini veriyor
        scaffoldBackgroundColor: const Color(0xFF0D0D12),

        // Ana vurgu rengim Cyan (parlak turkuaz). Neon efekti için bunu seçtim
        primaryColor: Colors.cyanAccent,

        // AppBar (üst çubuk) temasını özelleştiriyorum
        appBarTheme: const AppBarTheme(
          // AppBar'ın arkaplanını şeffaf yapıyorum, arkadaki içerik görünsün
          backgroundColor: Colors.transparent,
          // Gölge efektini kaldırıyorum, düz ve modern görünsün
          elevation: 0,
          // Başlığı ortaya hizalıyorum
          centerTitle: true,
          // Başlık yazısının stilini ayarlıyorum: cyan renk, kalın, harfler arası boşluk
          titleTextStyle: TextStyle(
            color: Colors.cyanAccent,
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),

      // Uygulama ilk açıldığında AnaSayfa widget'ını gösteriyorum
      home: const AnaSayfa(),
    );
  }
}
