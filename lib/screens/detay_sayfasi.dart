import 'package:flutter/material.dart';

class DetaySayfasi extends StatelessWidget {
  final Map<String, String> veri;
  final Color glow;

  const DetaySayfasi({super.key, required this.veri, required this.glow});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D12),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400.0,
            pinned: true,
            backgroundColor: const Color(0xFF0D0D12),
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                veri['baslik']!,
                style: TextStyle(
                  color: glow,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                  shadows: [Shadow(color: glow, blurRadius: 15)],
                ),
              ),
              background: Hero(
                tag: 'resim_${veri['id']}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      veri['resim']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                    // Tarama çizgileri efekti (Futuristik his)
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            const Color(0xFF0D0D12).withOpacity(0.5),
                            const Color(0xFF0D0D12),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                    decoration: BoxDecoration(
                      color: glow.withOpacity(0.1),
                      border: Border.all(color: glow),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Text(
                      'BAĞLANTI KURULDU // ${veri['altBaslik']}',
                      style: TextStyle(color: glow, fontFamily: 'Courier', fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'DOSYA İÇERİĞİ:',
                    style: TextStyle(
                      color: Colors.white54,
                      fontSize: 14,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    veri['detay']!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      height: 1.8,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 50),
                  // Geri Dönüş
                  Center(
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white30),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.close, color: Colors.white54),
                            SizedBox(width: 10),
                            Text('BAĞLANTIYI KES', style: TextStyle(color: Colors.white54, letterSpacing: 2)),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
