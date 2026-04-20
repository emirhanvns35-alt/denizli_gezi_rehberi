# KİŞİSELLEŞTİRİLMİŞ BİLGİ VE KEŞİF UYGULAMASI PROJE RAPORU

## 1. KAPAK VE ÖĞRENCİ BİLGİLERİ

- **Adı Soyadı:** [Adınızı Soyadınızı Buraya Yazın]
- **Öğrenci Numarası:** [Öğrenci Numaranızı Buraya Yazın]
- **Bölüm/Sınıf:** [Bölüm ve Sınıf Bilginizi Yazın]
- **Proje Adı:** Siber-Denizli Veri Tabanı (Fütüristik Gezi Rehberi)
- **Proje Konusu:** Denizli ilini ve turistik yerlerini, "Siberpunk / Gelecek" temasıyla harmanlayarak tanıtan alışılmışın dışında, modern ve estetik bir mobil uygulama.
- **GitHub Linki:** [Github Repo Linkini Buraya Ekleyin]

---

## 2. PROJE AMACI VE FİKRİ

**Projenin Amacı:**
Gezi rehberi denilince akla gelen "beyaz arkaplanlı sıkıcı liste" tabularını yıkmak. Denizli'yi sıradan bir turizm kenti gibi değil, sanki bir bilim kurgu filmindeki keşfedilecek gizemli bir gezegenmiş gibi sunarak uygulamayı kullananları şaşırtmak ve arayüz programlama (UI) yeteneklerimi en üst düzeyde sergilemektir.

**Neden bu konuyu seçtim?**
Denizli sahip olduğu eşsiz travertenleri (Pamukkale), antik Roma kalıntıları (Hierapolis) ve Mars'ı andıran Salda Gölü ile zaten gerçeküstü bir yer. Ben de bu hissi desteklemek için uygulamayı koyu tema (Dark Mode), parlayan neon renkler (Cyan, Purple), bulanık cam efektleri (Glassmorphism) ve sinematik geçişler (Hero Animations) ile donatarak tamamen eşsiz, "komple başka" bir arayüz tasarladım. Böylece hem Flutter'ı ne kadar iyi anladığımı hem de yaratıcı vizyonumu kanıtlamış oldum.

---

## 3. TEMEL KLASÖR YAPISI

```text
denizli_gezi_rehberi/
│
├── lib/
│   ├── main.dart             # Karanlık (Dark) Tema ve Material ayarlarının merkezi
│   └── screens/
│       ├── ana_sayfa.dart    # Neon bulanık daireler ve Glassmorphism içeren giriş ekranı
│       ├── liste_sayfasi.dart# Glowing (parlayan) kartlar ve Hero animasyonları barındıran liste
│       └── detay_sayfasi.dart# Parallax efektiyle kaydırılabilir fütüristik veri okuma sayfası
│
├── pubspec.yaml              # Proje yapılandırmaları ve bağımlılıklar
```

---

## 4. KOD BLOKLARI VE TEKNİK AÇIKLAMALAR

### 4.1. `ana_sayfa.dart` (Glassmorphism ve Stack Mimarisi)

```dart
// (Kodun önemli kısımları)
body: Stack(
  children: [
    // Arkaplan şekilleri
    Positioned(
      top: -100, left: -100,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.cyanAccent.withOpacity(0.2),
          boxShadow: const [BoxShadow(color: Colors.cyanAccent, blurRadius: 100)]
        ),
      ),
    ),
    // Cam Efekti (Glassmorphism)
    ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          color: Colors.white.withOpacity(0.05),
          child: Text('Antik çağların büyüleyici atmosferini...'),
        ),
      ),
    ),
  ]
)
```

**Kendi Açıklamam:**
Uygulamaya girer girmez kullanıcının etkilenmesi gerekiyordu. Düz bir renk veya resim yerine `Stack` kullanarak arka plana neon renklerde parlayan bulanık daireler ekledim. Ortadaki metin kutusunu ise sıradan bir `Container` yapmak yerine, arkasındaki renkleri buzlu camın arkasından gösteriyormuş gibi yapan `BackdropFilter` (Glassmorphism) efektiyle kapladım. Ortaya çıkan derinlik hissi uygulamanın siberpunk ruhunu yansıtıyor. Sayfa geçişini ise yine `Navigator.push` ile sağladım.

---

### 4.2. `liste_sayfasi.dart` (ListView.separated ve Glowing Cards)

```dart
body: ListView.separated(
  itemCount: veriler.length,
  separatorBuilder: (context, index) => const SizedBox(height: 25),
  itemBuilder: (context, index) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (context) => DetaySayfasi(veri: yer, glow: glowColor)));
      },
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFF1A1A24),
          border: Border.all(color: glowColor.withOpacity(0.5), width: 2),
          boxShadow: [BoxShadow(color: glowColor.withOpacity(0.2), blurRadius: 20)],
        ),
        child: Hero(
          tag: 'resim_${yer['id']}',
          child: Image.network(yer['resim']),
        )
      )
    );
  }
)
```

**Kendi Açıklamam:**
Verileri hocamızın şart koştuğu gibi listelemek için `ListView.separated` kullandım. Her kart sıradan bir kutu olmak yerine `border` ve `boxShadow` kullanılarak sanki karanlıkta etrafına neon ışık saçıyormuş gibi tasarlandı. Resimleri `Hero` widget'ı ile sardım. Bu çok önemli bir detay çünkü bir karta tıklandığında resim aniden diğer sayfada belirmiyor, bunun yerine uçarak ve büyüyerek muazzam bir animasyonla detay sayfasına yerleşiyor.

---

### 4.3. `detay_sayfasi.dart` (SliverAppBar ve Fütüristik Metin Okuma)

```dart
body: CustomScrollView(
  slivers: [
    SliverAppBar(
      expandedHeight: 400.0,
      pinned: true,
      flexibleSpace: FlexibleSpaceBar(
        title: Text(veri['baslik'], style: TextStyle(shadows: [Shadow(color: glow, blurRadius: 15)])),
        background: Hero(
          tag: 'resim_${veri['id']}',
          child: Stack(
            children: [
              Image.network(veri['resim']),
              // Tarama çizgileri efekti
              Container(decoration: BoxDecoration(gradient: LinearGradient(...))),
            ]
          )
        ),
      ),
    ),
    // İçerik ve Navigator.pop
  ]
)
```

**Kendi Açıklamam:**
Detay sayfasında kullanıcı sadece bilgi okumuyor, sanki bir veri tabanına sızmış gibi hissediyor. `SliverAppBar` kullanarak ekranın yarısını devasa bir resme ayırdım ve aşağı kaydırdıkça bu resmin yok olmasını (parallax) sağladım. Resmin üstüne tarama çizgileri efekti (gradient) atarak atmosferi güçlendirdim. 

En altta ise "Geri Dön" yazmak yerine temaya uygun olarak "BAĞLANTIYI KES" yazan özel tasarım bir buton oluşturdum. Bu butona tıklandığında `Navigator.pop(context)` devreye giriyor ve veri tabanından çıkış yapılıyor.

---

## 5. EKRAN GÖRÜNTÜLERİ

> **Not:** Uygulama tamamen baştan ve yepyeni bir siberpunk temasıyla kodlandı. Lütfen uygulamayı tarayıcıda açın ve bu 3 muazzam sayfanın yepyeni ekran görüntülerini alıp bu alana yerleştirin!

1. **Ana Sayfa (Gelecekten Bir Bakış)**
   *[Buraya görsel gelecek]*

2. **Veri Tabanı Listesi (Glowing Cards)**
   *[Buraya görsel gelecek]*

3. **Detay Sayfası (Dosya Okuma Arayüzü)**
   *[Buraya görsel gelecek]*
