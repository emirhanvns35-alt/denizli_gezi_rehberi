// Flutter'ın Material kütüphanesini import ediyorum - tüm widget'lar bunun içinde
import 'package:flutter/material.dart';

// Liste sayfasına geçiş yapabilmem için o dosyayı dahil ediyorum
import 'liste_sayfasi.dart';

// BackdropFilter (bulanıklaştırma efekti) için dart:ui kütüphanesini ekliyorum.
// Glassmorphism efektini yapabilmek için bu kütüphane lazım.
import 'dart:ui';

// Ana sayfa widget'ım. Uygulama açıldığında ilk bu ekran karşılıyor.
// StatelessWidget yaptım çünkü bu sayfada değişen bir veri yok,
// sadece statik bir karşılama ekranı.
class AnaSayfa extends StatelessWidget {
  const AnaSayfa({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Scaffold'un body kısmında Stack kullanıyorum.
      // Stack, widget'ları üst üste koymamı sağlıyor.
      // Böylece arkaplan resmi, karartma efekti, neon daire ve yazıları
      // katman katman üst üste yerleştirebiliyorum.
      body: Stack(
        // StackFit.expand ile Stack'in tüm ekranı kaplamasını sağlıyorum
        fit: StackFit.expand,
        children: [
          // ===== KATMAN 1: ARKAPLAN RESMİ =====
          // Denizli'nin genel bir fotoğrafını arkaplanda gösteriyorum.
          // Image.asset ile projenin içindeki (assets klasörü) resmi yüklüyorum.
          // BoxFit.cover ile resmin ekranı tamamen kaplamasını, boşluk kalmamasını sağlıyorum.
          Image.asset(
            'assets/images/denizli.jpg',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          // ===== KATMAN 2: GRADIENT (RENK GEÇİŞİ) KARARTMA =====
          // Resmin üstüne yarı saydam koyu bir gradient koyuyorum.
          // Böylece resim tamamen görünmüyor, üstündeki yazılar rahat okunuyor.
          // LinearGradient ile yukarıdan aşağıya doğru giderek koyulaşan bir geçiş yaptım.
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  // Üstte %30 saydamlık - resim biraz görünüyor
                  const Color(0xFF0D0D12).withOpacity(0.3),
                  // Ortada %70 saydamlık - resim azalıyor
                  const Color(0xFF0D0D12).withOpacity(0.7),
                  // Altta tamamen koyu - alt kısım tamamen karanlık
                  const Color(0xFF0D0D12),
                ],
              ),
            ),
          ),

          // ===== KATMAN 3: NEON PARLAYAN DAİRE =====
          // Positioned ile dairenin konumunu belirliyorum (sol üst köşeye, biraz dışarı taşacak şekilde).
          // Bu daire siberpunk hissini veriyor, sanki bir neon ışık yansıması gibi.
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 300,
              height: 300,
              decoration: BoxDecoration(
                // Yuvarlak şekil veriyorum
                shape: BoxShape.circle,
                // Çok hafif saydam cyan renk
                color: Colors.cyanAccent.withOpacity(0.15),
                // boxShadow ile etrafına bulanık neon parıltı ekliyorum
                // blurRadius ve spreadRadius yüksek tutarak geniş bir ışıma efekti oluşturuyorum
                boxShadow: const [
                  BoxShadow(color: Colors.cyanAccent, blurRadius: 100, spreadRadius: 50)
                ],
              ),
            ),
          ),

          // ===== KATMAN 4: ANA İÇERİK (Yazılar, Buton vs.) =====
          // SafeArea ile içeriğin telefon çentiklerinin altında kalmasını engelliyorum
          SafeArea(
            child: Center(
              child: Padding(
                // Sağdan ve soldan 20 piksel boşluk bırakıyorum
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  // İçerikleri dikeyde ortaya hizalıyorum
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Keşif ikonu - cyan renkli, 80 piksel boyutunda
                    const Icon(Icons.explore_rounded, size: 80, color: Colors.cyanAccent),
                    const SizedBox(height: 20),

                    // Alt başlık yazısı
                    const Text(
                      'GELECEKTEN\nBİR BAKIŞ:',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.grey,
                        // letterSpacing ile harfler arasına boşluk koyuyorum, daha şık duruyor
                        letterSpacing: 4,
                      ),
                    ),

                    // Ana başlık: "DENİZLİ" yazısı - çok büyük ve parlayan
                    const Text(
                      'DENİZLİ',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 60,
                        // w900 = en kalın font ağırlığı
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        letterSpacing: 8,
                        // Shadow ile yazının arkasına cyan renkli neon parıltı efekti ekliyorum
                        // blurRadius ne kadar yüksekse o kadar geniş parlar
                        shadows: [
                          Shadow(color: Colors.cyanAccent, blurRadius: 20),
                        ]
                      ),
                    ),
                    const SizedBox(height: 40),

                    // ===== GLASSMORPHISM EFEKTİ (BUZLU CAM) =====
                    // ClipRRect ile köşeleri yuvarlak yapıyorum
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      // BackdropFilter arkadaki her şeyi bulanıklaştırıyor.
                      // sigmaX ve sigmaY bulanıklık şiddetini belirliyor.
                      // Bu sayede cam efekti (glassmorphism) oluşuyor.
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                        child: Container(
                          padding: const EdgeInsets.all(25),
                          decoration: BoxDecoration(
                            // Çok hafif beyaz (%5 saydamlık) - buzlu cam hissi
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(20),
                            // İnce beyaz kenarlık - camın kenarı gibi
                            border: Border.all(color: Colors.white.withOpacity(0.1)),
                          ),
                          // Açıklama metni
                          child: const Text(
                            'Antik çağların büyüleyici atmosferini, siberpunk bir perspektifle keşfetmeye hazır mısınız? Sınırları aşın.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                              // height: satır yüksekliği, 1.6 ile satırlar arası boşluk artıyor
                              height: 1.6,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 50),

                    // ===== GİRİŞ BUTONU =====
                    // ElevatedButton kullanıyorum ama arkaplanını şeffaf yapıp
                    // gradient (renk geçişi) ile kendi tasarımımı oluşturdum.
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      // Butona basıldığında Navigator.push ile liste sayfasına geçiş yapıyorum.
                      // push = yeni sayfayı mevcut sayfanın üstüne koy demek.
                      // MaterialPageRoute ile hangi sayfaya gideceğimi belirtiyorum.
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ListeSayfasi()),
                        );
                      },
                      // Ink widget'ı ile butonun içine gradient (cyan → mor) geçişi koyuyorum
                      child: Ink(
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Colors.cyanAccent, Colors.purpleAccent],
                          ),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                          // Row ile yazı ve ikonu yan yana koyuyorum
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'SİSTEME GİRİŞ YAP',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                              SizedBox(width: 10),
                              // Güç tuşu ikonu - siberpunk temasına uygun
                              Icon(Icons.power_settings_new, color: Colors.black),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
