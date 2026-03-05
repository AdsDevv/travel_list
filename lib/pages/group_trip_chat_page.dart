import 'package:flutter/material.dart';
import 'detail/chat_detail_page.dart'; // Import halaman detail chat

class GroupTripChatPage extends StatelessWidget {
  const GroupTripChatPage({super.key});

  final List<Map<String, dynamic>> chatGroups = const [
    {
      'id': 1,
      'name': 'Trip to Japan 2026',
      'members': 5,
      'lastMessage': 'Aku udah booking hotel di Tokyo nih!',
      'time': '10:30',
      'unread': 3,
      'icon': Icons.terrain,
      'color': 0xFFFF6B6B,
      'membersOnline': 2,
      'destination': 'Tokyo, Osaka, Kyoto',
      'date': '12-20 Mar 2026',
    },
    {
      'id': 2,
      'name': 'Bali Family Trip',
      'members': 8,
      'lastMessage': 'Jangan lupa bawa sunscreen ya',
      'time': '09:15',
      'unread': 5,
      'icon': Icons.water,
      'color': 0xFF4ECDC4,
      'membersOnline': 3,
      'destination': 'Bali, Indonesia',
      'date': '5-10 Apr 2024',
    },
    {
      'id': 3,
      'name': 'Backpacker Europe',
      'members': 4,
      'lastMessage': 'Next stop: Amsterdam!',
      'time': 'Kemarin',
      'unread': 0,
      'icon': Icons.flight,
      'color': 0xFF45B7D1,
      'membersOnline': 1,
      'destination': 'Paris, Amsterdam, Berlin',
      'date': '1-20 Mei 2024',
    },
    {
      'id': 4,
      'name': 'Gili Islands Trip',
      'members': 6,
      'lastMessage': 'Siapa mau snorkeling besok?',
      'time': 'Kemarin',
      'unread': 2,
      'icon': Icons.beach_access,
      'color': 0xFF96CEB4,
      'membersOnline': 2,
      'destination': 'Gili T, Gili Air',
      'date': '15-18 Jun 2024',
    },
    {
      'id': 5,
      'name': 'Yogyakarta Culture Tour',
      'members': 7,
      'lastMessage': 'Candi Borobudur buka jam 6 pagi',
      'time': '20/03',
      'unread': 1,
      'icon': Icons.museum,
      'color': 0xFFFFE194,
      'membersOnline': 0,
      'destination': 'Jogja, Solo',
      'date': '25-30 Jun 2024',
    },
    {
      'id': 6,
      'name': 'Singapore Malaysia Trip',
      'members': 5,
      'lastMessage': 'Universal Studios hari ini!',
      'time': '19/03',
      'unread': 0,
      'icon': Icons.location_city,
      'color': 0xFF6B5B95,
      'membersOnline': 1,
      'destination': 'Singapore, Kuala Lumpur',
      'date': '10-17 Jul 2024',
    },
    {
      'id': 7,
      'name': 'Raja Ampat Diving',
      'members': 4,
      'lastMessage': 'Siap-siap diving besok pagi',
      'time': '18/03',
      'unread': 4,
      'icon': Icons.water_drop,
      'color': 0xFFE91E63,
      'membersOnline': 2,
      'destination': 'Raja Ampat',
      'date': '5-12 Agu 2024',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Search Bar
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: const Row(
            children: [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 10),
              Expanded(
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Cari grup chat...',
                    border: InputBorder.none,
                    hintStyle: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Header Status
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Grup Chat Aktif',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  '${chatGroups.length} grup',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.blue,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // ListView.custom
        Expanded(
          child: ListView.custom(
            padding: const EdgeInsets.all(16),
            childrenDelegate: SliverChildBuilderDelegate(
              (context, index) {
                final chat = chatGroups[index];
                return InkWell(
                  onTap: () {
                    // Navigasi ke halaman detail chat
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatDetailPage(chatGroup: chat),
                      ),
                    );
                  },
                  child: Container(
                    key: ValueKey(chat['id']),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: _buildChatGroupCard(chat, index),
                  ),
                );
              },
              childCount: chatGroups.length,
              findChildIndexCallback: (Key key) {
                final ValueKey valueKey = key as ValueKey;
                final int index = chatGroups.indexWhere(
                  (c) => c['id'].toString() == valueKey.value.toString(),
                );
                return index != -1 ? index : null;
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildChatGroupCard(Map<String, dynamic> chat, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Baris 1: Avatar, Nama Grup, Waktu
            Row(
              children: [
                // Avatar Grup
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: Color(chat['color']).withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(
                      chat['icon'],
                      color: Color(chat['color']),
                      size: 28,
                    ),
                  ),
                ),
                const SizedBox(width: 12),

                // Nama Grup dan Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              chat['name'],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            chat['time'],
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.people, size: 12, color: Colors.grey[400]),
                          const SizedBox(width: 4),
                          Text(
                            '${chat['members']} anggota',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey[600],
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 4,
                            height: 4,
                            decoration: BoxDecoration(
                              color: Colors.grey[400],
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Container(
                            width: 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '${chat['membersOnline']} online',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.green[700],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Baris 2: Destinasi dan Tanggal
            Row(
              children: [
                Icon(Icons.flight_takeoff, size: 12, color: Colors.blue[400]),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    chat['destination'],
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.blue[700],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 10,
                        color: Colors.grey[600],
                      ),
                      const SizedBox(width: 4),
                      Text(
                        chat['date'],
                        style: TextStyle(fontSize: 10, color: Colors.grey[700]),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Baris 3: Pesan Terakhir
            Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.chat_bubble_outline,
                        size: 14,
                        color: Colors.grey[400],
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          chat['lastMessage'],
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[800],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),

                // Unread Badge
                if (chat['unread'] > 0)
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: const BoxDecoration(
                      color: Colors.blue,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${chat['unread']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                // Icon panah
                Icon(Icons.chevron_right, size: 20, color: Colors.grey[400]),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
