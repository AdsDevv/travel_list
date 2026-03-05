import 'package:flutter/material.dart';
import 'detail/visited_detail_page.dart';

class VisitedPlacesPage extends StatelessWidget {
  const VisitedPlacesPage({super.key});

  final List<Map<String, dynamic>> visitedPlaces = const [
    {
      'name': 'Raja Ampat',
      'location': 'Papua, Indonesia',
      'date': '12-18 Des 2023',
      'budget': 'Rp 15.500.000',
      'icon': Icons.water_drop,
      'color': 0xFFFF6B6B,
      'rating': 5,
      'review': 'Surga bawah laut yang luar biasa!',
      'imageUrl':
          'https://images.unsplash.com/photo-1559128010-7c1ad6e1b6a5?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'tripType': 'Liburan Keluarga',
      'duration': '6 hari',
      'hotel': 'Raja Ampat Dive Lodge',
      'favoriteFood': 'Ikan Bakar',
      'activities': ['Diving', 'Snorkeling', 'Island Hopping', 'Fotografi'],
    },
    {
      'name': 'Labuan Bajo',
      'location': 'NTT, Indonesia',
      'date': '3-7 Nov 2023',
      'budget': 'Rp 12.800.000',
      'icon': Icons.sailing,
      'color': 0xFF4ECDC4,
      'rating': 5,
      'review': 'Komodo dan sunset di puncak!',
      'imageUrl':
          'https://images.unsplash.com/photo-1516426122078-c23e76319801?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'tripType': 'Trip dengan Teman',
      'duration': '4 hari',
      'hotel': 'Seaesta Komodo',
      'favoriteFood': 'Seafood BBQ',
      'activities': ['Liveaboard', 'Trekking', 'Sunset Hunting', 'Snorkeling'],
    },
    {
      'name': 'Malaysia',
      'location': 'Kuala Lumpur, Genting',
      'date': '20-25 Sep 2023',
      'budget': 'Rp 9.800.000',
      'icon': Icons.location_city,
      'color': 0xFF45B7D1,
      'rating': 4,
      'review': 'Twin Towers dan Genting Highlands',
      'imageUrl':
          'https://images.unsplash.com/photo-1596422846543-75c6fc197f07?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'tripType': 'Family Trip',
      'duration': '5 hari',
      'hotel': 'Genting Grand',
      'favoriteFood': 'Nasi Lemak',
      'activities': ['Theme Park', 'Shopping', 'City Tour', 'Cable Car'],
    },
    {
      'name': 'Vietnam',
      'location': 'Hanoi, Halong Bay',
      'date': '8-14 Agu 2023',
      'budget': 'Rp 11.200.000',
      'icon': Icons.directions_boat,
      'color': 0xFF96CEB4,
      'rating': 5,
      'review': 'Halong Bay magical banget!',
      'imageUrl':
          'https://images.unsplash.com/photo-1528127269322-539801943592?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'tripType': 'Backpacker',
      'duration': '6 hari',
      'hotel': 'Cruise Boat',
      'favoriteFood': 'Pho',
      'activities': ['Cruise', 'Cave Exploration', 'Street Food', 'Cultural'],
    },
    {
      'name': 'Thailand',
      'location': 'Phuket, Phi Phi',
      'date': '15-21 Jun 2023',
      'budget': 'Rp 10.500.000',
      'icon': Icons.beach_access,
      'color': 0xFFFFE194,
      'rating': 4,
      'review': 'Maya Bay indah banget!',
      'imageUrl':
          'https://images.unsplash.com/photo-1537953773345-1720a2e19dc1?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'tripType': 'Couple',
      'duration': '6 hari',
      'hotel': 'Phi Phi Island Village',
      'favoriteFood': 'Tom Yum Goong',
      'activities': ['Island Hopping', 'Snorkeling', 'Night Market', 'Spa'],
    },
    {
      'name': 'Bandung',
      'location': 'Jawa Barat',
      'date': '5-7 Mei 2023',
      'budget': 'Rp 3.200.000',
      'icon': Icons.forest,
      'color': 0xFF6B5B95,
      'rating': 4,
      'review': 'Weekend healing di kawah',
      'imageUrl':
          'https://images.unsplash.com/photo-1565967511849-5a2eb7bcf599?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'tripType': 'Weekend Gateaway',
      'duration': '2 hari',
      'hotel': 'Padma Hotel',
      'favoriteFood': 'Surabi',
      'activities': ['Kawah Putih', 'Factory Outlet', 'Kuliner', 'Farm House'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Header Summary Sederhana
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildSummaryItem(
                '${visitedPlaces.length}',
                'Total',
                Icons.place,
              ),
              _buildSummaryItem(
                '${visitedPlaces.where((p) => p['location'].contains('Indonesia')).length}',
                'Lokal',
                Icons.home,
              ),
              _buildSummaryItem(
                '${visitedPlaces.where((p) => !p['location'].contains('Indonesia')).length}',
                'Luar',
                Icons.public,
              ),
            ],
          ),
        ),

        // ListView.builder
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: visitedPlaces.length,
            itemBuilder: (context, index) {
              final place = visitedPlaces[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VisitedDetailPage(place: place),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Column(
                    children: [
                      // Baris utama
                      Row(
                        children: [
                          // Icon
                          Container(
                            width: 45,
                            height: 45,
                            decoration: BoxDecoration(
                              color: Color(place['color']).withOpacity(0.1),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              place['icon'],
                              color: Color(place['color']),
                              size: 22,
                            ),
                          ),
                          const SizedBox(width: 12),

                          // Nama dan Lokasi
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  place['name'],
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      size: 12,
                                      color: Colors.grey[400],
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      place['location'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          // Budget
                          Text(
                            place['budget'],
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      // Baris informasi tambahan (rating, tanggal, review)
                      Row(
                        children: [
                          // Rating bintang
                          Row(
                            children: List.generate(5, (starIndex) {
                              return Icon(
                                starIndex < place['rating']
                                    ? Icons.star
                                    : Icons.star_border,
                                size: 14,
                                color: Colors.amber[600],
                              );
                            }),
                          ),
                          const SizedBox(width: 12),

                          // Tanggal
                          Row(
                            children: [
                              Icon(
                                Icons.calendar_today,
                                size: 12,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(width: 4),
                              Text(
                                place['date'],
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),

                          const Spacer(),

                          // Icon panah
                          Icon(
                            Icons.chevron_right,
                            size: 20,
                            color: Colors.grey[400],
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Review text
                      Row(
                        children: [
                          Icon(
                            Icons.chat_bubble_outline,
                            size: 12,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              '"${place['review']}"',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[700],
                                fontStyle: FontStyle.italic,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue, size: 22),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        Text(label, style: TextStyle(fontSize: 11, color: Colors.grey[600])),
      ],
    );
  }
}
