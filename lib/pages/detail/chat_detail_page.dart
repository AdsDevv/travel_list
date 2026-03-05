import 'package:flutter/material.dart';

class ChatDetailPage extends StatefulWidget {
  // Perbaiki jadi StatefulWidget
  final Map<String, dynamic> chatGroup;

  const ChatDetailPage({super.key, required this.chatGroup});

  @override
  State<ChatDetailPage> createState() => _ChatDetailPageState();
}

class _ChatDetailPageState extends State<ChatDetailPage> {
  // Data dummy pesan-pesan dalam grup - HAPUS const
  late final List<Map<String, dynamic>> messages = [
    {
      'id': 1,
      'sender': 'Andri Adi S',
      'senderInitial': 'AS',
      'message':
          'Halo semua! Siap-siap buat trip ke ${widget.chatGroup['destination']}?',
      'time': '09:00',
      'isMe': true,
      'color': 0xFFFF6B6B,
    },
    {
      'id': 2,
      'sender': 'Budi Santoso',
      'senderInitial': 'BS',
      'message': 'Siap! Aku udah booking tiket pesawat',
      'time': '09:05',
      'isMe': false,
      'color': 0xFF4ECDC4,
    },
    {
      'id': 3,
      'sender': 'Citra Dewi',
      'senderInitial': 'CD',
      'message': 'Aku juga. Nanti kita kumpul di bandara jam berapa?',
      'time': '09:07',
      'isMe': false,
      'color': 0xFF45B7D1,
    },
    {
      'id': 4,
      'sender': 'Andri Adi S',
      'senderInitial': 'AS',
      'message': 'Rencananya jam 6 pagi ya biar tidak terburu-buru',
      'time': '09:10',
      'isMe': true,
      'color': 0xFFFF6B6B,
    },
    {
      'id': 5,
      'sender': 'Dian Pratama',
      'senderInitial': 'DP',
      'message': 'Jangan lupa bawa paspor dan visa',
      'time': '09:12',
      'isMe': false,
      'color': 0xFF96CEB4,
    },
    {
      'id': 6,
      'sender': 'Eka Putri',
      'senderInitial': 'EP',
      'message': 'Sudah siap semua. Aku bawa kamera buat foto-foto',
      'time': '09:15',
      'isMe': false,
      'color': 0xFFFFE194,
    },
    {
      'id': 7,
      'sender': 'Andri Adi S',
      'senderInitial': 'AS',
      'message': widget.chatGroup['lastMessage'], // Bisa pakai dari parameter
      'time': widget.chatGroup['time'],
      'isMe': true,
      'color': 0xFFFF6B6B,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            // Avatar Grup di AppBar
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(widget.chatGroup['color']).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                widget.chatGroup['icon'],
                color: Color(widget.chatGroup['color']),
                size: 20,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.chatGroup['name'],
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    '${widget.chatGroup['membersOnline']} online • ${widget.chatGroup['members']} anggota',
                    style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.phone_outlined, color: Colors.black54),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.black54),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Info Trip Banner
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.blue[100]!),
            ),
            child: Row(
              children: [
                Icon(Icons.flight_takeoff, size: 20, color: Colors.blue[400]),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.chatGroup['destination'],
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[800],
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.chatGroup['date'],
                        style: TextStyle(fontSize: 12, color: Colors.blue[600]),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Trip Info',
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.blue,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Daftar Pesan
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: messages.length,
              reverse: true, // Pesan terbaru di bawah
              itemBuilder: (context, index) {
                final message = messages[messages.length - 1 - index];
                return _buildMessageBubble(message);
              },
            ),
          ),

          // Input Message
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.grey[200]!)),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: Icon(Icons.add_circle_outline, color: Colors.blue[400]),
                  onPressed: () {},
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Tulis pesan...',
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send, color: Colors.blue[400]),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(Map<String, dynamic> message) {
    final bool isMe = message['isMe'];

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe) ...[
            // Avatar Pengirim (untuk pesan orang lain)
            Container(
              width: 35,
              height: 35,
              margin: const EdgeInsets.only(right: 8),
              decoration: BoxDecoration(
                color: Color(message['color']).withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  message['senderInitial'],
                  style: TextStyle(
                    color: Color(message['color']),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isMe
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                if (!isMe)
                  Padding(
                    padding: const EdgeInsets.only(left: 4, bottom: 4),
                    child: Text(
                      message['sender'],
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isMe ? Colors.blue : Colors.grey[100],
                    borderRadius: BorderRadius.circular(20).copyWith(
                      bottomLeft: isMe
                          ? const Radius.circular(20)
                          : const Radius.circular(4),
                      bottomRight: isMe
                          ? const Radius.circular(4)
                          : const Radius.circular(20),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message['message'],
                        style: TextStyle(
                          fontSize: 14,
                          color: isMe ? Colors.white : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        message['time'],
                        style: TextStyle(
                          fontSize: 9,
                          color: isMe
                              ? Colors.white.withOpacity(0.7)
                              : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (isMe) const SizedBox(width: 8), // Spacer untuk pesan sendiri
        ],
      ),
    );
  }
}
