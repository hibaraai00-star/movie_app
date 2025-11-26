import 'package:flutter/material.dart';

/// เนื้อหาของแท็บ "อันดับ"
class RankingTabContent extends StatelessWidget {
  const RankingTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    // mock data สำหรับลิสต์อันดับ
    final List<Map<String, String>> items = [
      {
        'rank': '1',
        'title': 'พ่อบ้านพันปี (พากย์ไทย)',
        'subtitle': 'ตบหน้าเอาคืน นอกใจ โมเดิร์น',
        'views': '289K',
        'image': 'https://picsum.photos/seed/rank1/400/600',
      },
      {
        'rank': '2',
        'title': 'โชคชะตาพบพาให้เจอ (พากย์ไทย)',
        'subtitle': 'แก้แค้น นอกใจ ดั่งครรภ์',
        'views': '221K',
        'image': 'https://picsum.photos/seed/rank2/400/600',
      },
      {
        'rank': '3',
        'title': 'ทะลุมิติภาสะสมรัก (พากย์ไทย)',
        'subtitle': 'หักมุม ระบบ ข้ามเวลา',
        'views': '201K',
        'image': 'https://picsum.photos/seed/rank3/400/600',
      },
      {
        'rank': '4',
        'title': 'เมื่อหัวใจเลิกยื้อ',
        'subtitle': 'ไล่บาป โมเดิร์น โรแมนติก',
        'views': '189K',
        'image': 'https://picsum.photos/seed/rank4/400/600',
      },
      {
        'rank': '5',
        'title': 'กับดักใจในเงาแค้น',
        'subtitle': 'แก้แค้น หักมุม นอกใจ',
        'views': '189K',
        'image': 'https://picsum.photos/seed/rank5/400/600',
      },
    ];

    return Container(
      // ทำ gradient ด้านบนให้ฟีลน้ำตาลไล่ลงดำเหมือนในรูป
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0x553A241E), // น้ำตาลโปร่ง ๆ
            Color(0xFF101015), // ดำเข้มด้านล่าง
          ],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        children: [
          // แถบปุ่มย่อย "ยอดนิยม / ค้นหายอดฮิต / ใหม่มาแรง"
          _buildSubTabRow(),
          const SizedBox(height: 16),
          // สร้างการ์ดตามจำนวน items
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _RankingCard(
                rank: item['rank']!,
                title: item['title']!,
                subtitle: item['subtitle']!,
                views: item['views']!,
                imageUrl: item['image']!,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// แถวปุ่มย่อยใต้ "อันดับ" → ยอดนิยม / ค้นหายอดฮิต / ใหม่มาแรง
  Widget _buildSubTabRow() {
    return Row(
      children: [
        // ปุ่ม "ยอดนิยม" (active)
        _SubChip(label: 'ยอดนิยม', isActive: true),
        const SizedBox(width: 8),
        _SubChip(label: 'ค้นหายอดฮิต'),
        const SizedBox(width: 8),
        _SubChip(label: 'ใหม่มาแรง'),
      ],
    );
  }
}

/// ปุ่มเล็ก ๆ ทรงเม็ดยา ในแถว "ยอดนิยม / ค้นหายอดฮิต / ใหม่มาแรง"
class _SubChip extends StatelessWidget {
  final String label;
  final bool isActive;

  const _SubChip({required this.label, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF8B1A22) : const Color(0xFF252525),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.white70,
          fontSize: 12,
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}

/// การ์ดอันดับแต่ละแถว
class _RankingCard extends StatelessWidget {
  final String rank; // ลำดับ 1,2,3,...
  final String title; // ชื่อเรื่อง
  final String subtitle; // แท็กสั้น ๆ ด้านล่างชื่อ
  final String views; // จำนวนวิวด้านขวา
  final String imageUrl; // รูปโปสเตอร์

  const _RankingCard({
    required this.rank,
    required this.title,
    required this.subtitle,
    required this.views,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // กล่องใหญ่โค้งมนสีเข้ม ๆ ตามรูป
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C22),
        borderRadius: BorderRadius.circular(18),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // เลขอันดับด้านซ้าย
          SizedBox(
            width: 24,
            child: Text(
              rank,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 8),
          // รูปโปสเตอร์
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              imageUrl,
              width: 60,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          // ข้อมูลกลาง (ชื่อ + แท็กบรรทัดสอง)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ชื่อเรื่อง
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                // แท็กบรรทัดสอง
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Views + ไอคอนเปลวไฟด้านขวา
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.whatshot, // เปลวไฟ
                color: Colors.white70,
                size: 18,
              ),
              const SizedBox(height: 2),
              Text(
                views,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
