import 'package:flutter/material.dart';
import 'detail/hotel_detail_page.dart'; // Import halaman detail

class HotelListPage extends StatelessWidget {
  const HotelListPage({super.key});

  final List<Map<String, dynamic>> hotels = const [
    {
      'id': 1,
      'name': 'The Ritz-Carlton',
      'location': 'Jakarta',
      'imageUrl':
          'https://images.unsplash.com/photo-1566073771259-6a8506099945?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'rating': 4.9,
      'price': 'Rp 2.500.000',
      'facilities': ['Kolam Renang', 'Spa', 'Gym'],
      'type': 'Mewah',
      'rooms': '150 kamar',
      'checkIn': '14:00',
      'checkOut': '12:00',
      'parking': 'Tersedia',
      'wifi': 'Gratis',
      'description':
          'Hotel mewah bintang 5 di pusat kota Jakarta dengan pemandangan kota yang menakjubkan.',
    },
    {
      'id': 2,
      'name': 'Hotel Indonesia Kempinski',
      'location': 'Jakarta',
      'imageUrl':
          'https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'rating': 4.8,
      'price': 'Rp 2.100.000',
      'facilities': ['Kolam Renang', 'Spa', 'Bar'],
      'type': 'Mewah',
      'rooms': '200 kamar',
      'checkIn': '14:00',
      'checkOut': '12:00',
      'parking': 'Tersedia',
      'wifi': 'Gratis',
      'description':
          'Hotel ikonik di Bundaran HI dengan arsitektur megah dan layanan terbaik.',
    },
    {
      'id': 3,
      'name': 'Aston Priority Simatupang',
      'location': 'Jakarta',
      'imageUrl':
          'https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'rating': 4.5,
      'price': 'Rp 850.000',
      'facilities': ['Kolam Renang', 'Gym', 'Restoran'],
      'type': 'Bisnis',
      'rooms': '180 kamar',
      'checkIn': '14:00',
      'checkOut': '12:00',
      'parking': 'Tersedia',
      'wifi': 'Gratis',
      'description':
          'Hotel bisnis modern dengan fasilitas lengkap di kawasan bisnis Jakarta Selatan.',
    },
    {
      'id': 4,
      'name': 'Santika Premiere Bintaro',
      'location': 'Tangerang',
      'imageUrl':
          'https://images.unsplash.com/photo-1455587734955-081b22074882?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'rating': 4.3,
      'price': 'Rp 650.000',
      'facilities': ['Kolam Renang', 'Restoran', 'Parkir'],
      'type': 'Menengah',
      'rooms': '140 kamar',
      'checkIn': '14:00',
      'checkOut': '12:00',
      'parking': 'Tersedia',
      'wifi': 'Gratis',
      'description':
          'Hotel nyaman dengan harga terjangkau, cocok untuk keluarga dan pebisnis.',
    },
    {
      'id': 5,
      'name': 'Ibis Styles Jakarta',
      'location': 'Jakarta',
      'imageUrl':
          'https://images.unsplash.com/photo-1551882547-ff40c63fe5fa?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'rating': 4.2,
      'price': 'Rp 550.000',
      'facilities': ['Restoran', 'Free WiFi', 'Parkir'],
      'type': 'Budget',
      'rooms': '120 kamar',
      'checkIn': '14:00',
      'checkOut': '12:00',
      'parking': 'Tersedia',
      'wifi': 'Gratis',
      'description':
          'Hotel budget modern dengan desain colorful, cocok untuk backpacker.',
    },
    {
      'id': 6,
      'name': 'The Trans Resort',
      'location': 'Bandung',
      'imageUrl':
          'https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'rating': 4.7,
      'price': 'Rp 1.800.000',
      'facilities': ['Kolam Renang', 'Spa', 'Kids Club'],
      'type': 'Resort',
      'rooms': '160 kamar',
      'checkIn': '14:00',
      'checkOut': '12:00',
      'parking': 'Tersedia',
      'wifi': 'Gratis',
      'description':
          'Resor mewah di Bandung dengan pemandangan pegunungan dan fasilitas keluarga.',
    },
    {
      'id': 7,
      'name': 'Four Points by Sheraton',
      'location': 'Bali',
      'imageUrl':
          'https://images.unsplash.com/photo-1571896349842-33c89424de2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80',
      'rating': 4.6,
      'price': 'Rp 1.200.000',
      'facilities': ['Kolam Renang', 'Beach Access', 'Spa'],
      'type': 'Resort',
      'rooms': '200 kamar',
      'checkIn': '14:00',
      'checkOut': '12:00',
      'parking': 'Tersedia',
      'wifi': 'Gratis',
      'description':
          'Resor tepi pantai di Bali dengan akses langsung ke pantai dan sunset view.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Filter Section Sederhana
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[50],
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey[200]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Filter Hotel',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _buildFilterChip('Semua', true),
                    _buildFilterChip('Mewah', false),
                    _buildFilterChip('Resort', false),
                    _buildFilterChip('Bisnis', false),
                    _buildFilterChip('Budget', false),
                  ],
                ),
              ),
            ],
          ),
        ),

        // ListView.separated
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: hotels.length,
            separatorBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(height: 1, color: Colors.grey[200]),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '★ Hotel ${index + 1} ★',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey[400],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(height: 1, color: Colors.grey[200]),
                    ),
                  ],
                ),
              );
            },
            itemBuilder: (context, index) {
              final hotel = hotels[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HotelDetailPage(hotel: hotel),
                    ),
                  );
                },
                child: _buildHotelCard(hotel),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (selected) {},
        backgroundColor: Colors.grey[100],
        selectedColor: Colors.blue,
        checkmarkColor: Colors.white,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : Colors.grey[700],
          fontSize: 12,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  Widget _buildHotelCard(Map<String, dynamic> hotel) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Gambar Hotel
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              hotel['imageUrl'],
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  color: Colors.grey[300],
                  child: Center(
                    child: Icon(
                      Icons.broken_image,
                      size: 40,
                      color: Colors.grey[500],
                    ),
                  ),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 150,
                  color: Colors.grey[200],
                  child: Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.blue),
                    ),
                  ),
                );
              },
            ),
          ),

          // Info Hotel
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // Baris 1: Nama dan Tipe
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        hotel['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getTypeColor(hotel['type']).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        hotel['type'],
                        style: TextStyle(
                          fontSize: 10,
                          color: _getTypeColor(hotel['type']),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Baris 2: Lokasi dan Rating
                Row(
                  children: [
                    Icon(Icons.location_on, size: 14, color: Colors.grey[400]),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        hotel['location'],
                        style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                      ),
                    ),
                    Icon(Icons.star, size: 14, color: Colors.amber[600]),
                    const SizedBox(width: 4),
                    Text(
                      hotel['rating'].toString(),
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      Icons.chevron_right,
                      size: 18,
                      color: Colors.grey[400],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Baris 3: Fasilitas
                SizedBox(
                  height: 28,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: hotel['facilities'].length,
                    itemBuilder: (context, index) {
                      final facility = hotel['facilities'][index];
                      return Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[100],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _getFacilityIcon(facility),
                              size: 12,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              facility,
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[700],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 12),

                // Baris 4: Harga
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Harga/malam',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                    Text(
                      hotel['price'],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getTypeColor(String type) {
    switch (type) {
      case 'Mewah':
        return Colors.purple;
      case 'Resort':
        return Colors.green;
      case 'Bisnis':
        return Colors.blue;
      case 'Menengah':
        return Colors.orange;
      case 'Budget':
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }

  IconData _getFacilityIcon(String facility) {
    switch (facility) {
      case 'Kolam Renang':
        return Icons.pool;
      case 'Spa':
        return Icons.spa;
      case 'Gym':
        return Icons.fitness_center;
      case 'Restoran':
        return Icons.restaurant;
      case 'Free WiFi':
        return Icons.wifi;
      case 'Bar':
        return Icons.local_bar;
      case 'Parkir':
        return Icons.local_parking;
      case 'Kids Club':
        return Icons.child_care;
      case 'Beach Access':
        return Icons.beach_access;
      default:
        return Icons.check_circle;
    }
  }
}
