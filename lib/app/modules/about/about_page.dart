import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tentang Chef',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header dengan Foto Chef
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.deepOrange, Colors.orange[300]!],
                ),
              ),
              child: Column(
                children: [
                  const SizedBox(height: 32),
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                      color: Colors.grey[300],
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/images/chef_renggo_contact.jpg',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[300],
                            child: const Icon(
                              Icons.person,
                              size: 80,
                              color: Colors.grey,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Chef Renggo Pandora',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Chef Spesialis Masakan Nusantara',
                    style: TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Biodata
                  const Text(
                    'Profil',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Chef Renggo Pandora adalah seorang chef profesional yang telah berdedikasi lebih dari 15 tahun dalam dunia kuliner Nusantara. Dengan passion yang mendalam terhadap cita rasa tradisional Indonesia, Chef Renggo telah mengabdikan karirnya untuk melestarikan dan mengembangkan resep-resep warisan nenek moyang.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.6,
                        color: Colors.black87,
                      ),
                      textAlign: TextAlign.justify,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Pengalaman
                  const Text(
                    'Pengalaman & Prestasi',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),

                  _buildExperienceCard(
                    year: '2008 - 2012',
                    title: 'Sous Chef',
                    place: 'Hotel Grand Nusantara, Jakarta',
                    description:
                        'Memulai karir sebagai sous chef di salah satu hotel bintang 5 terkemuka di Jakarta, mendalami teknik memasak tradisional dan modern.',
                    icon: Icons.restaurant_menu,
                    color: Colors.blue,
                  ),

                  _buildExperienceCard(
                    year: '2012 - 2016',
                    title: 'Head Chef',
                    place: 'Restoran Rasa Nusantara, Bandung',
                    description:
                        'Menjabat sebagai kepala koki dan mengembangkan menu khas Nusantara dengan sentuhan kontemporer yang mendapat apresiasi tinggi.',
                    icon: Icons.workspace_premium,
                    color: Colors.orange,
                  ),

                  _buildExperienceCard(
                    year: '2016 - 2020',
                    title: 'Executive Chef',
                    place: 'Kuliner Heritage Indonesia',
                    description:
                        'Memimpin tim kuliner dalam riset dan dokumentasi resep-resep tradisional dari berbagai daerah di Indonesia.',
                    icon: Icons.stars,
                    color: Colors.purple,
                  ),

                  _buildExperienceCard(
                    year: '2020 - Sekarang',
                    title: 'Konsultan Kuliner & Educator',
                    place: 'Independen',
                    description:
                        'Berbagi ilmu dan pengalaman melalui workshop, buku resep, dan platform digital untuk melestarikan kuliner Nusantara.',
                    icon: Icons.school,
                    color: Colors.green,
                  ),

                  const SizedBox(height: 24),

                  // Keahlian
                  const Text(
                    'Keahlian Khusus',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _buildSkillChip('Masakan Padang'),
                      _buildSkillChip('Masakan Jawa'),
                      _buildSkillChip('Masakan Sunda'),
                      _buildSkillChip('Masakan Manado'),
                      _buildSkillChip('Masakan Bali'),
                      _buildSkillChip('Bumbu Tradisional'),
                      _buildSkillChip('Fermentasi'),
                      _buildSkillChip('Food Styling'),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Quote
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.orange[50]!, Colors.deepOrange[50]!],
                      ),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.deepOrange[200]!),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.format_quote,
                          size: 40,
                          color: Colors.deepOrange,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Masakan adalah warisan budaya yang harus kita jaga. Setiap resep memiliki cerita, setiap rasa membawa kenangan. Mari kita lestarikan kekayaan kuliner Nusantara untuk generasi mendatang.',
                          style: TextStyle(
                            fontSize: 15,
                            fontStyle: FontStyle.italic,
                            height: 1.6,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '- Chef Renggo Pandora',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange[900],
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

  Widget _buildExperienceCard({
    required String year,
    required String title,
    required String place,
    required String description,
    required IconData icon,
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
              child: Icon(icon, color: color, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    year,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    place,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 13,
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

  Widget _buildSkillChip(String label) {
    return Chip(
      label: Text(
        label,
        style: const TextStyle(fontSize: 13, color: Colors.white),
      ),
      backgroundColor: Colors.deepOrange,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }
}
