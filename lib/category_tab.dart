import 'package:flutter/material.dart';

/// เนื้อหาของแท็บ "หมวดหมู่"
class CategoryTabContent extends StatelessWidget {
  const CategoryTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    // list ของหมวดหมู่แต่ละแถว (ซ้ายคือปุ่มแดง "ทั้งหมด / ยอดนิยม", ขวาของแต่ละแถวคือหมวด)
    final List<_CategoryRowData> rows = [
      _CategoryRowData(mainLabel: 'ทั้งหมด', tags: ['เอเชีย', 'อเมริกา']),
      _CategoryRowData(mainLabel: 'ทั้งหมด', tags: ['พากย์ไทย', 'ซับไทย']),
      _CategoryRowData(mainLabel: 'ทั้งหมด', tags: ['VIP']),
      _CategoryRowData(
        mainLabel: 'ทั้งหมด',
        tags: ['โรแมนติก', 'หญิงแกร่ง', 'ชายเก่ง'],
      ),
      _CategoryRowData(
        mainLabel: 'ทั้งหมด',
        tags: ['ท่านประธาน', 'แก้แค้น', 'หักมุม', 'แต่งก่อนรักทีหลัง'],
      ),
      _CategoryRowData(mainLabel: 'ยอดนิยม', tags: ['ล่าสุด']),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      children: [
        // แถวหมวดหมู่หลายๆ แถวด้านบน
        ...rows.map(
          (row) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _CategoryRow(row: row),
          ),
        ),
        const SizedBox(height: 12),
        // grid ของเรื่องแนะนำตามหมวด (เหมือนหน้าแรก แต่เน้นว่ามาจากหมวดหมู่)
        _buildCategoryGrid(),
      ],
    );
  }

  /// grid การ์ดซีรีส์ด้านล่าง (3 คอลัมน์)
  Widget _buildCategoryGrid() {
    final List<Map<String, String>> dramas = [
      {
        'title': 'ทะลุมิติมาสะสมรัก (พากย์ไทย)',
        'tag': 'มาแรง',
        'views': '28M',
        'image': 'https://picsum.photos/seed/cat1/400/600',
        'sub': 'หักมุม',
      },
      {
        'title': 'หลงรักเธอในฤดูที่ไม่มีฉัน',
        'tag': 'มาแรง',
        'views': '43.4M',
        'image': 'https://picsum.photos/seed/cat2/400/600',
        'sub': 'รักสามเส้า',
      },
      {
        'title': 'จูบไม่พัก รักไม่แผ่ว (พากย์ไทย)',
        'tag': 'มาแรง',
        'views': '584K',
        'image': 'https://picsum.photos/seed/cat3/400/600',
        'sub': 'นอกใจ',
      },
      {
        'title': 'กับดักใจในเงาแค้น',
        'tag': 'มาแรง',
        'views': '3.1M',
        'image': 'https://picsum.photos/seed/cat4/400/600',
        'sub': 'แก้แค้น',
      },
      {
        'title': 'คุณชายในตะวันร้อน',
        'tag': 'มาแรง',
        'views': '9.8M',
        'image': 'https://picsum.photos/seed/cat5/400/600',
        'sub': 'ท่านประธาน',
      },
      {
        'title': 'รักนี้ขอสู้ทั้งหัวใจ',
        'tag': 'มาแรง',
        'views': '5.2M',
        'image': 'https://picsum.photos/seed/cat6/400/600',
        'sub': 'หญิงแกร่ง',
      },
    ];

    return GridView.count(
      crossAxisCount: 3, // 3 คอลัมน์
      childAspectRatio: 0.5, // การ์ดยาวแนวตั้ง
      crossAxisSpacing: 12,
      mainAxisSpacing: 16,
      shrinkWrap: true, // ให้ grid ใช้พื้นที่เท่าที่จำเป็น
      physics: const NeverScrollableScrollPhysics(), // ไม่ให้ grid scroll เอง
      children: dramas
          .map(
            (item) => _CategoryDramaCard(
              title: item['title']!,
              tag: item['tag']!,
              views: item['views']!,
              sub: item['sub']!,
              imageUrl: item['image']!,
            ),
          )
          .toList(),
    );
  }
}

/// ข้อมูลของแต่ละแถวหมวดหมู่
class _CategoryRowData {
  final String mainLabel; // ปุ่มด้านซ้าย (ทั้งหมด / ยอดนิยม)
  final List<String> tags; // หมวดด้านขวา

  _CategoryRowData({required this.mainLabel, required this.tags});
}

/// widget แต่ละแถวหมวดหมู่ (ปุ่มแดงด้านซ้าย + ตัวเลือกหมวดด้านขวา)
class _CategoryRow extends StatelessWidget {
  final _CategoryRowData row;

  const _CategoryRow({required this.row});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ปุ่มแดงด้านซ้าย "ทั้งหมด" / "ยอดนิยม"
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: const Color(0xFF8B1A22),
            borderRadius: BorderRadius.circular(999),
          ),
          child: Text(
            row.mainLabel,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(width: 12),
        // ด้านขวา ใช้ Wrap เพื่อให้ขึ้นบรรทัดใหม่เองถ้าแน่น
        Expanded(
          child: Wrap(
            spacing: 24, // ระยะห่างในแถวเดียวกัน
            runSpacing: 4, // ระยะห่างเวลาขึ้นบรรทัดใหม่
            children: row.tags
                .map(
                  (t) => Text(
                    t,
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                )
                .toList(),
          ),
        ),
      ],
    );
  }
}

/// การ์ดซีรีส์สำหรับ grid ในหน้า "หมวดหมู่"
class _CategoryDramaCard extends StatelessWidget {
  final String title;
  final String tag; // ป้ายเล็กๆ "มาแรง"
  final String views; // จำนวนวิว
  final String sub; // แท็กสั้นๆ ใต้ชื่อ (เช่น "หักมุม")
  final String imageUrl; // URL รูป

  const _CategoryDramaCard({
    required this.title,
    required this.tag,
    required this.views,
    required this.sub,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // รูปการ์ดด้านบน
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(imageUrl, fit: BoxFit.cover),
                // gradient ด้านล่างรูป
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    height: 50,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                ),
                // ป้าย tag มุมซ้ายบน
                Positioned(
                  top: 6,
                  left: 6,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.pinkAccent,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      tag,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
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
                      const Icon(
                        Icons.play_arrow,
                        size: 14,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        views,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 6),
        // ชื่อเรื่อง
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
        const SizedBox(height: 2),
        // แท็กสั้นๆ ใต้ชื่อ (เช่น หักมุม / รักสามเส้า)
        Text(
          sub,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
      ],
    );
  }
}
