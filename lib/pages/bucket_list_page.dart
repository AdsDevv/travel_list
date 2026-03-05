import 'package:flutter/material.dart';
import 'detail/destination_detail_page.dart';

class BucketListPage extends StatelessWidget {
  const BucketListPage({super.key});

  final List<Map<String, dynamic>> destinations = const [
    {
      'name': 'Bali',
      'budget': 'Rp 8.500.000',
      'icon': Icons.water,
      'color': 0xFFFF6B6B,
      'imageUrl':
          'https://images.unsplash.com/photo-1537996194471-e657df975ab4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'location': 'Indonesia',
      'bestMonth': 'Apr - Okt',
      'language': 'Indonesia, Inggris',
      'description':
          'Pulau Dewata dengan pantai eksotis, budaya yang kaya, dan sunset yang memukau.',
      'activities': ['Surfing', 'Yoga', 'Spa', 'Cultural Tour', 'Snorkeling'],
      'foodTip': 'Coba babi guling, bebek betutu, dan sate lilit',
      'transportTip': 'Sewa motor untuk explore lebih bebas',
    },
    {
      'name': 'Swiss',
      'budget': 'Rp 35.000.000',
      'icon': Icons.location_on,
      'color': 0xFF4ECDC4,
      'imageUrl':
          'https://images.unsplash.com/photo-1530122037265-a5f1f91d3b99?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'location': 'Eropa',
      'bestMonth': 'Jun - Agu',
      'language': 'Jerman, Prancis, Italia',
      'description':
          'Negara dengan pegunungan Alpen yang indah, danau jernih, dan desa-desa cantik.',
      'activities': ['Ski', 'Hiking', 'Train Journey', 'Cheese Tasting'],
      'foodTip': 'Coba fondue, raclette, dan coklat Swiss',
      'transportTip': 'Gunakan Swiss Travel Pass untuk transportasi',
    },
    {
      'name': 'Maldives',
      'budget': 'Rp 40.000.000',
      'icon': Icons.beach_access,
      'color': 0xFF45B7D1,
      'imageUrl':
          'https://images.unsplash.com/photo-1514282401047-d79a71a590e8?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'location': 'Asia Selatan',
      'bestMonth': 'Nov - Apr',
      'language': 'Dhivehi, Inggris',
      'description':
          'Surga tropis dengan water villa, laut biru jernih, dan terumbu karang indah.',
      'activities': ['Diving', 'Snorkeling', 'Island Hopping', 'Spa'],
      'foodTip': 'Coba seafood segar dan masakan lokal Maldivian',
      'transportTip': 'Gunakan speedboat atau sea plane ke resort',
    },
    {
      'name': 'Korea Selatan',
      'budget': 'Rp 20.000.000',
      'icon': Icons.nightlife,
      'color': 0xFF96CEB4,
      'imageUrl':
          'https://images.unsplash.com/photo-1517154421773-0529f29ea451?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'location': 'Asia Timur',
      'bestMonth': 'Sep - Nov',
      'language': 'Korea',
      'description':
          'Negara dengan perpaduan budaya tradisional dan modern, K-Pop, dan kuliner lezat.',
      'activities': ['Shopping', 'K-Pop Tour', 'Temple Visit', 'Street Food'],
      'foodTip': 'Coba kimchi, bibimbap, Korean BBQ, dan tteokbokki',
      'transportTip': 'Gunakan T-money card untuk transportasi umum',
    },
    {
      'name': 'Prancis',
      'budget': 'Rp 30.000.000',
      'icon': Icons.tour,
      'color': 0xFFFFE194,
      'imageUrl':
          'https://images.unsplash.com/photo-1502602898657-3e91760cbb34?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'location': 'Eropa Barat',
      'bestMonth': 'Mei - Jul',
      'language': 'Prancis',
      'description':
          'Negara romantis dengan Menara Eiffel, museum kelas dunia, dan kuliner terkenal.',
      'activities': ['Museum Tour', 'Wine Tasting', 'Fine Dining', 'Shopping'],
      'foodTip': 'Coba croissant, escargot, cheese, dan wine Prancis',
      'transportTip': 'Gunakan Metro untuk transportasi di Paris',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Nama User
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hai Andri Adi S,',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 4),
              Text(
                'Total Saldo Saat Ini',
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),
              SizedBox(height: 4),
              Text(
                'Rp 30.700.000',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Menu cepat sederhana
        const Text(
          'Destinasi Impian',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        // List destinasi sederhana dengan InkWell untuk navigasi
        ...destinations
            .map(
              (dest) => InkWell(
                onTap: () {
                  // Navigasi ke halaman detail
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          DestinationDetailPage(destination: dest),
                    ),
                  );
                },
                child: _buildSimpleItem(dest),
              ),
            )
            .toList(),
      ],
    );
  }

  Widget _buildSimpleItem(Map<String, dynamic> dest) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Icon sederhana
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Color(dest['color']).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(dest['icon'], color: Color(dest['color']), size: 20),
          ),
          const SizedBox(width: 12),

          // Nama destinasi
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dest['name'],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  dest['location'],
                  style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          // Budget
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                dest['budget'],
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                dest['bestMonth'],
                style: TextStyle(fontSize: 10, color: Colors.grey[500]),
              ),
            ],
          ),

          Icon(Icons.chevron_right, size: 20, color: Colors.grey[400]),
        ],
      ),
    );
  }
}
