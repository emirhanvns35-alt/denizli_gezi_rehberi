// Material kütüphanesini import ediyorum
import 'package:flutter/material.dart';

// Detay sayfasına geçiş yapabilmek için o dosyayı dahil ediyorum
import 'detay_sayfasi.dart';

// Liste sayfası widget'ım. Denizli'nin turistik yerlerini kart kart listeleyen sayfa.
// StatelessWidget çünkü liste sabit, değişmiyor.
class ListeSayfasi extends StatelessWidget {
  const ListeSayfasi({super.key});

  // Tüm turistik yerlerin verilerini burada bir liste (List) olarak tutuyorum.
  // Her bir eleman Map<String, String> tipinde, yani anahtar-değer çiftleri.
  // id, başlık, alt başlık, detay metni, resim yolu ve renk bilgisi var.
  final List<Map<String, String>> veriler = const [
    {
      'id': '1',
      'baslik': 'PAMUKKALE',
      'altBaslik': 'BEYAZ BÖLGE // SEKTÖR 01',
      'detay': 'Denizli\'nin dünyaya armağanı olan Pamukkale Travertenleri, binlerce yıldır yeraltı fay hatlarından sızan kalsiyum karbonat yüklü termal suların yeryüzüyle buluşup oksijenle tepkimeye girmesi sonucu oluşmuştur. Bembeyaz pamuk tarlalarını andıran bu yapılar, UNESCO Dünya Mirası Listesi\'nde haklı yerini almıştır.\n\nSistem kayıtlarına göre bu bölge, sadece görsel bir şölen değil, aynı zamanda binlerce yıldır insanlara şifa dağıtan devasa bir biyolojik yenilenme (şifa) merkezidir. Antik çağlarda Bergama krallarının ve Roma imparatorlarının bile banyo yapmak için aylar süren yolculuklarla buraya geldiği bilinmektedir. Gün batımında suyun yüzeyine vuran kızıl ve mor neon renk tonları, bu bölgeyi adeta başka bir gezegenin yüzeyindeymişsiniz gibi hissettirir.',
      'resim': 'assets/images/pamukkale.jpg',
      'renk': '0xFF00E5FF', // Cyan
    },
    {
      'id': '2',
      'baslik': 'HİERAPOLİS',
      'altBaslik': 'ANTİK HARABELER // SEKTÖR 02',
      'detay': 'Pamukkale\'nin hemen yanı başında, devasa fay hattının üzerine kurulu \"Kutsal Şehir\" Hierapolis. Frigya ve Roma mimarisinin en büyüleyici örneklerini barındıran bu metropol, geçmişte ölüm ve yaşamın iç içe geçtiği ruhani bir merkezdi. Büyük depremlerle defalarca yıkılmasına rağmen, inanılmaz bir şekilde devasa amfi tiyatrosu, Apollon Tapınağı ve Anadolu\'nun en büyük antik mezarlığı olan nekropolü (ölüler şehri) hala ayaktadır.\n\nEn dikkat çekici noktası ise içinde binlerce yıllık dev mermer sütunların devrildiği ve 36 derece şifalı sıcak suların bulunduğu Kleopatra Havuzu\'dur. Bu havuza daldığınızda antik dönemin yıkıntıları arasında, adeta zamanda donmuş bir su altı müzesinde yüzüyormuş hissine kapılacaksınız. Siber veri tabanında, buranın geçmişin kodlarını en iyi koruyan bölge olduğu raporlanmıştır.',
      'resim': 'assets/images/Hierapolis.jpg',
      'renk': '0xFFE040FB', // Purple
    },
    {
      'id': '3',
      'baslik': 'LAODİKYA',
      'altBaslik': 'KAYIP METROPOL // SEKTÖR 03',
      'detay': 'İncil\'de adı geçen yedi kiliseden birine ev sahipliği yapan Laodikya, antik dünyanın en zengin ticaret ve tekstil merkezlerinden biriydi. Öyle ki, büyük bir depremde yıkıldığında Roma İmparatorluğu\'nun yardımını bile \"Biz kendi şehrimizi kendimiz inşa ederiz\" diyerek reddedecek kadar güçlü bir ekonomiye sahipti.\n\nGünümüzde devasa stadyumu, anıtsal çeşmeleri, surları ve Suriye Caddesi adı verilen dev mermer döşemeli antik yolu ile ayaktadır. Geceleri şehrin yıkıntıları arasında dolaştığınızda, binlerce yıl öncesinin tüccarlarının ve dokumacılarının ayak seslerini duyabilirsiniz. Kazı çalışmalarıyla her geçen gün yeraltından yeni sırlar çıkarılan bu kayıp metropol, tarihin derinliklerindeki veri akışını günümüze taşıyan devasa bir sunucu gibidir.',
      'resim': 'assets/images/laodikya.jpg',
      'renk': '0xFFFFAB00', // Amber/Orange
    },
    {
      'id': '4',
      'baslik': 'SALDA GÖLÜ',
      'altBaslik': 'MİNERAL REZERVİ // SEKTÖR 04',
      'detay': 'Her ne kadar idari olarak komşu şehir Burdur sınırları içinde kalsa da, Denizli\'nin kültürel ve turistik ekosistemine ayrılmaz bir şekilde bağlı olan efsanevi su kütlesi. Mars gezegenindeki Jezero Krateri ile birebir aynı magnezyum ağırlıklı kayaç yapılarına sahip olmasıyla dünyadaki en benzersiz coğrafi laboratuvarlardan biridir.\n\nBembeyaz kumsalları ve dünyada eşi benzeri olmayan koyu turkuaz rengi berrak suyuyla \"Türkiye\'nin Maldivleri\" olarak anılır. 184 metrelik derinliğiyle ülkenin en derin tatlı su göllerinden biri olan Salda, çevresindeki çam ormanlarıyla tamamen izole edilmiş bir sığınaktır. Fütüristik sistem kayıtlarına göre bu bölge, yeryüzünün en saf ve el değmemiş \"Mineral Rezervi\" olarak işaretlenmiştir.',
      'resim': 'assets/images/saldagölü.jpg',
      'renk': '0xFF64DD17', // Green
    },
    {
      'id': '5',
      'baslik': 'KAKLIK MAĞARASI',
      'altBaslik': 'YERALTI MİMARİSİ // SEKTÖR 05',
      'detay': '\"Yeraltındaki Pamukkale\" olarak bilinen Kaklık Mağarası, yeryüzünün kilometrelerce altına gizlenmiş, sarkıt, dikit ve damlataşı oluşumlarıyla dolu karanlık bir doğa harikasıdır. Mağaranın içinde sürekli akan ve yüksek oranda kükürt içeren termal sular, cilde şifa verirken ortama gizemli bir sis bulutu yayar.\n\nMağaranın içindeki termal suların oluşturduğu minyatür yeraltı travertenleri, yapay ışıklandırmalarla buluştuğunda tam bir siberpunk \"Yeraltı Sığınağı\" atmosferi yaratır. Yüzeyden gizlenmiş bu biyolojik yapı, güneş ışığı görmeden varlığını sürdüren eşsiz bitki ve yosun türlerine de ev sahipliği yapar. Keşfedilmeyi bekleyen bir yeraltı labirenti.',
      'resim': 'assets/images/kaklıkmağarası.jpg',
      'renk': '0xFFFF3D00', // Deep Orange / Red
    },
    {
      'id': '6',
      'baslik': 'DENİZLİ HOROZU',
      'altBaslik': 'ŞEHRİN SİMGESİ // MERKEZ ÜS',
      'detay': 'Denizli\'nin tüm genetik mirasını, rengini ve duruşunu temsil eden ikonik canlı. Sadece uzun ve gür ötüşüyle değil, aynı zamanda ihtişamlı tüyleri, dik duruşu ve kavgacı ruhuyla şehrin bağımsızlığını ve direncini simgeler. Şehrin tam kalbinde, Çınar Meydanı\'nda devasa bir cam heykeli bulunur.\n\nBu dev cam heykel, özellikle gece ışıklandırmaları açıldığında şehre enerji veren devasa bir güç reaktörüne dönüşür. Denizli Horozu, sistemdeki en önemli \"Otantik Varlık\" kodudur. Renkleri, sesi ve karakteriyle şehre gelenleri karşılayan en büyük simgedir. Bölge halkı için o bir hayvandan çok, şehrin siber ağının koruyucusudur.',
      'resim': 'assets/images/denizlihorozu.jpg',
      'renk': '0xFFFF1744', // Red Accent
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Üst çubuk (AppBar) ayarları
      appBar: AppBar(
        title: const Text('VERİ TABANI'),
        // Geri butonu - tıklandığında Navigator.pop ile önceki sayfaya dönüyor
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.cyanAccent),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      // ===== SAYFA İÇERİĞİ: ListView.separated =====
      // ListView.separated kullanıyorum çünkü her kartın arasına boşluk koymam gerekiyor.
      // Normal ListView'den farkı: separatorBuilder ile elemanlar arasına istediğim widget'ı koyabiliyorum.
      body: ListView.separated(
        // Listenin kenarlarından 20 piksel boşluk
        padding: const EdgeInsets.all(20),
        // Listedeki eleman sayısı = veriler listesinin uzunluğu
        itemCount: veriler.length,
        // Her iki kart arasına 25 piksel boşluk koyuyorum
        separatorBuilder: (context, index) => const SizedBox(height: 25),
        // Her bir kart elemanını burada oluşturuyorum
        itemBuilder: (context, index) {
          // O anki index'teki veriyi alıyorum
          final yer = veriler[index];
          // Renk string'ini Color objesine çeviriyorum (hex kodunu parse ediyorum)
          final glowColor = Color(int.parse(yer['renk']!));

          // ===== KART TASARIMI =====
          // GestureDetector ile karta dokunma (tıklama) özelliği ekliyorum
          return GestureDetector(
            onTap: () {
              // Tıklandığında Navigator.push ile detay sayfasına geçiş yapıyorum.
              // Veri ve renk bilgisini detay sayfasına parametre olarak gönderiyorum.
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetaySayfasi(veri: yer, glow: glowColor)),
              );
            },
            child: Container(
              // Kartın dekorasyonu - neon parlama efekti burada oluşuyor
              decoration: BoxDecoration(
                // Kartın arkaplan rengi - koyu lacivert
                color: const Color(0xFF1A1A24),
                // Köşeleri yuvarlak yapıyorum
                borderRadius: BorderRadius.circular(15),
                // Kartın kenarlığını o yerin neon rengiyle çiziyorum (%50 saydamlık)
                border: Border.all(color: glowColor.withOpacity(0.5), width: 2),
                // boxShadow ile kartın etrafına neon ışık efekti veriyorum
                // Bu efekt sayesinde kart karanlıkta parlıyor gibi görünüyor
                boxShadow: [
                  BoxShadow(color: glowColor.withOpacity(0.2), blurRadius: 20, spreadRadius: 2),
                ],
              ),
              // Column ile resim ve yazıları alt alta koyuyorum
              child: Column(
                children: [
                  // ===== KART RESMİ =====
                  // ClipRRect ile resmin üst köşelerini yuvarlak yapıyorum
                  // (kartın üst köşeleriyle uyumlu olsun diye)
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
                    // Hero widget'ı ile resmi sarıyorum.
                    // Hero, iki sayfa arasında resmin uçarak geçiş animasyonu yapmasını sağlıyor.
                    // tag değeri iki sayfada aynı olmalı ki Flutter hangi resmin hangi resme dönüşeceğini bilsin.
                    child: Hero(
                      tag: 'resim_${yer['id']}',
                      child: Image.asset(
                        yer['resim']!,
                        height: 150,
                        width: double.infinity,
                        // BoxFit.cover ile resim çerçeveyi tamamen kaplıyor, boşluk kalmıyor
                        fit: BoxFit.cover,
                        // Horoz resminde kafası görünsün diye alignment'ı topCenter yaptım
                        // Diğer resimlerde merkeze hizalı kalıyor
                        alignment: yer['id'] == '6' ? Alignment.topCenter : Alignment.center,
                      ),
                    ),
                  ),

                  // ===== KART ALT KISMI: Başlık ve İkon =====
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    // Row ile başlık yazılarını ve radar ikonunu yan yana koyuyorum
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Expanded ile yazıların geriye kalan tüm alanı kullanmasını sağlıyorum
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Yerin ana başlığı - büyük, kalın, beyaz
                              Text(
                                yer['baslik']!,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 2,
                                ),
                              ),
                              const SizedBox(height: 5),
                              // Alt başlık - küçük, neon renginde
                              Text(
                                yer['altBaslik']!,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: glowColor,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Radar ikonu - siberpunk temasına uygun, neon renginde
                        Icon(Icons.radar, color: glowColor, size: 30),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
