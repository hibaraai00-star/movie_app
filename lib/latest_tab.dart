// นำเข้า material พื้นฐานของ Flutter
import 'package:flutter/material.dart';

// Widget หลักของแท็บ "ใหม่ล่าสุด"
class LatestTabContent extends StatelessWidget {
  const LatestTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    // สร้าง dummy data สำหรับ list แต่ละเรื่อง
    final List<Map<String, String>> items = [
      {
        'date': '11/25',
        'title': 'องค์รักษ์หลงยุค',
        'desc':
            'ลูกศิษย์ผู้บัญชาการองค์รักษ์หลวง เมื่อตื่นขึ้นมาพบว่าตนเองได้ข้ามมิติมาอีก 500 ปีข้างหน้า และอยู่ในร่างของทายาท...',
        'tag': 'Top 7 ใหม่มาแรง',
        'episodes': '58 ตอน',
        'views': '69.9K',
        'image': 'https://picsum.photos/seed/latest1/400/600',
      },
      {
        'date': '11/24',
        'title': 'คิดบัญชีแค้น ปิดคดีร้าย',
        'desc':
            'ตำรวจหญิงจี้ธัญา เสียชีวิตขณะปฏิบัติหน้าที่ เมื่อลืมตาขึ้นอีกครั้ง เธอกลับกลายเป็นคุณหนูตัวจริงของตระกูลสิงหนาท...',
        'tag': 'Top 1 ใหม่มาแรง',
        'episodes': '83 ตอน',
        'views': '157K',
        'image': 'https://picsum.photos/seed/latest2/400/600',
      },
      {
        'date': '11/22',
        'title': 'เดิมพันรักมหาเศรษฐี',
        'desc':
            'รินลดาและพันญี่ปุ่นเป็นเพื่อนสนิทกันมาตั้งแต่เด็ก พิชญ์เคยให้สัญญาว่าหลังเรียนจบมหาวิทยาลัยจะแต่งงานกับรินลดา...',
        'tag': 'Top 4 ใหม่มาแรง',
        'episodes': '70 ตอน',
        'views': '467K',
        'image': 'https://picsum.photos/seed/latest3/400/600',
      },
    ];

    // ใช้ ListView ให้เลื่อนทั้งหน้าได้
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      children: [
        // แถว tab ย่อย "ออนไลน์แล้ว / เร็วๆ นี้"
        _buildSubTabBar(),
        const SizedBox(height: 12),
        // สร้าง list item จาก items
        ...items.map(
          (item) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: _LatestListItem(
              date: item['date']!,
              title: item['title']!,
              desc: item['desc']!,
              tag: item['tag']!,
              episodes: item['episodes']!,
              views: item['views']!,
              imageUrl: item['image']!,
            ),
          ),
        ),
      ],
    );
  }

  // แถบ tab ย่อยใต้ "ใหม่ล่าสุด" → ออนไลน์แล้ว / เร็วๆ นี้
  Widget _buildSubTabBar() {
    return Row(
      children: [
        // ปุ่ม "ออนไลน์แล้ว" (ทำเป็น active)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF8B1A22), // สีพื้นคล้ายแดงหม่น
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'ออนไลน์แล้ว',
            style: TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 8),
        // ปุ่ม "เร็วๆ นี้" (ยังไม่ active)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFF252525),
            borderRadius: BorderRadius.circular(999),
          ),
          child: const Text(
            'เร็วๆ นี้',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ),
      ],
    );
  }
}

// --------------------------------------------------
// Widget ย่อย: แถว list แต่ละเรื่องในแท็บ "ใหม่ล่าสุด"
// --------------------------------------------------
class _LatestListItem extends StatelessWidget {
  final String date; // วันที่มุมบนของโปสเตอร์
  final String title; // ชื่อเรื่อง
  final String desc; // คำโปรย
  final String tag; // ป้าย Top ใหม่มาแรง
  final String episodes; // จำนวนตอน
  final String views; // จำนวนวิว
  final String imageUrl; // URL รูปโปสเตอร์

  const _LatestListItem({
    required this.date,
    required this.title,
    required this.desc,
    required this.tag,
    required this.episodes,
    required this.views,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start, // ให้ด้านบนตรงกัน
      children: [
        // รูปโปสเตอร์ด้านซ้าย
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              // รูปหลัก
              Image.network(
                imageUrl,
                width: 110,
                height: 150,
                fit: BoxFit.cover,
              ),
              // วันที่มุมบนขวา
              Positioned(
                top: 6,
                right: 6,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    date,
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              ),
              // จำนวนวิวมุมล่างขวา
              Positioned(
                bottom: 6,
                right: 6,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.visibility, color: Colors.white, size: 12),
                    const SizedBox(width: 2),
                    Text(
                      views,
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        // ข้อมูลด้านขวา (ชื่อ, คำโปรย, tag, จำนวนตอน)
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ชื่อเรื่อง
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              // คำโปรย (ไม่เกิน 2 บรรทัด)
              Text(
                desc,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 8),
              // แถวล่าง: tag + จำนวนตอน
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ป้าย tag สีแดง
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B1A22),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                  // จำนวนตอนด้านขวา
                  Text(
                    episodes,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
