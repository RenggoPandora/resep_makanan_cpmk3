import 'package:flutter/material.dart';

class TipsPage extends StatelessWidget {
  const TipsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tips Memasak',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Image
            Container(
              height: 200,
              width: double.infinity,
              color: Colors.grey[300],
              child: Image.asset(
                'assets/images/tips_header.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: Colors.orange[100],
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.lightbulb,
                          size: 60,
                          color: Colors.orange[700],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Tips & Trik Memasak',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange[900],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tips Memasak dari Chef',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Kumpulan tips dan trik untuk memasak masakan tradisional Indonesia yang lezat',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                  const SizedBox(height: 24),

                  _buildTipCard(
                    icon: Icons.shopping_basket,
                    title: 'Pilih Bahan Berkualitas',
                    description:
                        'Gunakan bahan-bahan segar dan berkualitas. Untuk masakan tradisional, pilih daging yang segar, sayuran yang masih hijau, dan rempah-rempah yang masih baru untuk hasil maksimal.',
                    color: Colors.green,
                  ),

                  _buildTipCard(
                    icon: Icons.local_fire_department,
                    title: 'Kontrol Api dengan Tepat',
                    description:
                        'Masakan seperti rendang memerlukan api kecil untuk waktu yang lama, sedangkan tumisan memerlukan api besar. Kenali kebutuhan setiap masakan untuk hasil yang sempurna.',
                    color: Colors.red,
                  ),

                  _buildTipCard(
                    icon: Icons.timer,
                    title: 'Perhatikan Waktu Memasak',
                    description:
                        'Jangan terburu-buru. Masakan tradisional seperti gudeg dan rawon memerlukan waktu lama agar bumbu meresap sempurna. Kesabaran adalah kunci kelezatan.',
                    color: Colors.blue,
                  ),

                  _buildTipCard(
                    icon: Icons.grass,
                    title: 'Bumbu Harus Halus',
                    description:
                        'Haluskan bumbu dengan sempurna menggunakan blender atau ulekan. Bumbu yang halus akan meresap lebih baik dan menghasilkan tekstur yang lebih lembut.',
                    color: Colors.orange,
                  ),

                  _buildTipCard(
                    icon: Icons.water_drop,
                    title: 'Santan yang Tepat',
                    description:
                        'Untuk masakan bersantan, aduk terus saat memasak agar santan tidak pecah. Gunakan api kecil dan jangan sampai mendidih terlalu keras.',
                    color: Colors.brown,
                  ),

                  _buildTipCard(
                    icon: Icons.scale,
                    title: 'Takaran yang Pas',
                    description:
                        'Ikuti takaran bumbu dengan tepat, terutama untuk garam dan gula. Selalu cicip masakan sebelum disajikan dan sesuaikan dengan selera.',
                    color: Colors.purple,
                  ),

                  _buildTipCard(
                    icon: Icons.restaurant,
                    title: 'Penyajian yang Menarik',
                    description:
                        'Penyajian yang cantik membuat masakan lebih menggugah selera. Gunakan piring yang bersih, tambahkan garnish seperti daun bawang atau cabai rawit.',
                    color: Colors.pink,
                  ),

                  _buildTipCard(
                    icon: Icons.clean_hands,
                    title: 'Kebersihan adalah Utama',
                    description:
                        'Selalu cuci tangan sebelum memasak, bersihkan alat masak dengan baik, dan pastikan area memasak tetap bersih untuk menjaga higienitas makanan.',
                    color: Colors.teal,
                  ),

                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.orange[100]!, Colors.deepOrange[100]!],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.orange[900],
                          size: 30,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'Tips tambahan: Selalu masak dengan cinta dan kesabaran. Masakan yang dibuat dengan hati akan terasa lebih istimewa!',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.orange[900],
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
