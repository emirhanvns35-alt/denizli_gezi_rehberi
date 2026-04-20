# KİŞİSELLEŞTİRİLMİŞ BİLGİ VE KEŞİF UYGULAMASI PROJE RAPORU

## 1. KAPAK VE ÖĞRENCİ BİLGİLERİ

- **Adı Soyadı:** [Adınızı Soyadınızı Buraya Yazın]
- **Öğrenci Numarası:** [Öğrenci Numaranızı Buraya Yazın]
- **Bölüm/Sınıf:** [Bölüm Bilginizi Yazın]
- **Proje Adı:** Siber-Denizli Veri Tabanı (Fütüristik Gezi Rehberi)
- **Proje Konusu:** Denizli ilini ve turistik yerlerini, "Siberpunk / Gelecek" temasıyla harmanlayarak tanıtan modern ve estetik bir mobil rehber uygulaması.
- **GitHub Linki:** https://github.com/emirhanvns35/denizli_gezi_rehberi

---

## 2. PROJE AMACI VE FİKRİ

**Neden bu konuyu seçtim?**
Denizli denilince genelde akla sadece beyaz travertenler ve antik kentler geliyor. Ben bu klasik algıyı yıkmak ve Flutter'daki tasarım yeteneklerimi göstermek için "ya Denizli gelecekte bir siberpunk şehri olsaydı?" fikrinden yola çıktım. Amacım, kullanıcıya sadece bilgi vermek değil, sanki bir bilim kurgu filminin içindeymiş gibi bir deneyim sunmaktı.

**Uygulama ne işe yarıyor?**
Uygulama, Denizli'nin en önemli 6 turistik noktasını (Pamukkale, Hierapolis, Laodikya, Salda Gölü, Kaklık Mağarası ve Denizli Horozu) fütüristik bir arayüzle listeliyor. Kullanıcı her bir yerin üzerine tıkladığında o bölge hakkında detaylı teknik verilere ve tarihsel bilgilere ulaşıyor.

---

## 3. TEMEL KLASÖR YAPISI

Projemin dosya düzeni şu şekildedir:
- **lib/**: Uygulamanın tüm kodlarının olduğu ana klasör.
  - **main.dart**: Uygulamanın giriş noktası ve genel tema ayarları.
  - **screens/**: Ekran dosyalarımın bulunduğu klasör.
    - **ana_sayfa.dart**: Neon efektli giriş ekranı.
    - **liste_sayfasi.dart**: Kartlardan oluşan veri tabanı ekranı.
    - **detay_sayfasi.dart**: Bilgilerin okunduğu detay ekranı.
- **assets/images/**: Uygulamada kullandığım tüm yerel fotoğrafların bulunduğu klasör.
- **pubspec.yaml**: Proje bağımlılıkları ve asset tanımlamalarının yapıldığı yer.

---

## 4. KOD BLOKLARI VE TEKNİK AÇIKLAMALAR

### 4.1. main.dart (Tema ve Başlangıç Ayarları)
Bu dosyada uygulamamın genel kimliğini belirledim.

```dart
// Neden MaterialApp ve Theme kullandım?
// Uygulamanın her sayfasında tek tek renk ayarlamak yerine, MaterialApp içinde 
// darkTheme tanımladım. Böylece scaffoldBackgroundColor ile tüm sayfaların 
// arkaplanını tek seferde siberpunk laciverti yaptım.
return MaterialApp(
  title: 'Neon Denizli Rehberi',
  debugShowCheckedModeBanner: false, // O çirkin debug bandını kaldırmak için kullandım.
  themeMode: ThemeMode.dark,
  darkTheme: ThemeData(
    brightness: Brightness.dark,
    primaryColor: Colors.cyanAccent, // Neon turkuazı ana vurgu rengim yaptım.
  ),
  home: const AnaSayfa(), // İlk açılacak sayfamız.
);
```

### 4.2. ana_sayfa.dart (Giriş Ekranı ve Glassmorphism)
Kullanıcıyı etkileyen ilk ekran burası.

```dart
// Neden Stack kullandım?
// Arkaplana resmi koyup üzerine de neon daireleri ve yazıları eklemek için Stack widget'ı 
// şarttı. Widget'ları üst üste bindirerek derinlik hissi yarattım.

// Neden BackdropFilter (Glassmorphism) seçtim?
// Ortadaki metin kutusunu buzlu cam gibi yapmak istedim. BackdropFilter sayesinde 
// arkadaki resmi hafif bulanıklaştırarak modern bir görüntü elde ettim.

// Navigasyon nasıl çalışıyor?
onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (context) => const ListeSayfasi()),
  );
}
// Navigator.push kullanarak kullanıcıyı liste sayfasına "itiyorum".
```

### 4.3. liste_sayfasi.dart (ListView ve Kart Tasarımı)
Burada verileri düzenli bir sırada gösteriyoruz.

```dart
// Neden ListView.separated kullandım?
// Verilerim 6 taneydi ve alt alta kaydırılabilir olması gerekiyordu. 
// "separated" versiyonunu seçtim çünkü her kart arasına SizedBox ile 
// standart boşluklar koymak ListView içinde çok daha kolay.

// Neden Hero widget'ı kullandım?
// Bir karta tıklandığında resmin diğer sayfaya uçarak geçmesini istedim. 
// Bu, uygulamanın premium hissetmesini sağlayan en önemli detay oldu.

// Neden BoxDecoration kullandım?
// Kartların etrafına neon ışık (boxShadow) ve ince kenarlık (border) 
// eklemek için kullandım. Bu sayede kartlar karanlıkta parlıyormuş gibi göründü.
```

### 4.4. detay_sayfasi.dart (SliverAppBar ve Detaylar)
Kullanıcının veri okuduğu son durak.

```dart
// Neden CustomScrollView ve SliverAppBar kullandım?
// Sayfayı aşağı kaydırdıkça resmin küçülüp başlığın üste yapışmasını (parallax) 
// istedim. Standart AppBar ile bu dinamik görüntüyü yakalamak imkansızdı.

// Neden Navigator.pop kullandım?
// Kullanıcı işini bitirdiğinde "BAĞLANTIYI KES" butonuna basarak 
// yığındaki en üst sayfayı atıyor ve bir önceki ekrana güvenli bir şekilde dönüyor.
```

---

## 5. EKRAN GÖRÜNTÜLERİ

1. **Ana Sayfa: Gelecekten Bir Bakış**
![Ana Sayfa](screenshots/ansayfa.png)

2. **Veri Tabanı: Liste Sayfası**
![Liste Sayfası](screenshots/liste.png)

3. **Detay Sayfası: Veri Analizi**
![Detay Sayfası](screenshots/detay.png)

---

## 6. SONUÇ VE ÖĞRENİLENLER
Bu projeyi geliştirirken Flutter'da sadece widget kullanmayı değil, aynı zamanda kullanıcı deneyimini (UX) tasarlamayı öğrendim. `Stack` mimarisi ile katmanlı tasarımları, `Hero` ile akıcı animasyonları ve `Sliver` yapıları ile profesyonel kaydırma efektlerini uygulama şansım oldu. En önemlisi, yazdığım kodun her satırının bir amacı olması gerektiğini kavradım.
