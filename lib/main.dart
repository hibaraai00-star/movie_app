// main.dart
// ไฟล์หลักของแอป Flutter ตัวนี้

// 1) นำเข้า material package พื้นฐาน
import 'package:flutter/material.dart';

// 2) นำเข้าไฟล์หน้าต่าง ๆ ที่ถูกแยกไว้
//    ถ้าไฟล์ชื่อไม่ตรง ให้เช็คชื่อไฟล์ตัวเองแล้วแก้ให้ตรง
import 'latest_tab.dart';
import 'ranking_tab.dart';
import 'category_tab.dart';
import 'profile_tab.dart';

void main() {
  // 3) จุดเริ่มของโปรแกรม เรียก runApp แล้วส่ง MyApp เข้าไป
  runApp(const MyApp());
}

// 4) ตัวห่อใหญ่สุดของแอป ใช้ StatelessWidget ก็พอ
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 5) ใช้ MaterialApp เป็น root (จัดการ route / theme)
    return MaterialApp(
      debugShowCheckedModeBanner: false, // ซ่อนป้าย DEBUG มุมขวาบน
      title: 'Short Drama Demo',
      theme: ThemeData(
        brightness: Brightness.dark, // ธีมโทนมืด
        primaryColor: const Color(0xFFFF0066), // สีชมพูหลัก
      ),
      home: const HomePage(), // หน้าแรกของแอป
    );
  }
}

// 6) กำหนด enum สำหรับ top-tab ด้านบน
enum TopTab {
  forYou, // สำหรับคุณ
  latest, // ใหม่ล่าสุด
  ranking, // อันดับ
  category, // หมวดหมู่
  vip, // VIP (ตอนนี้ทำเป็น placeholder)
}

// 7) หน้า Home เป็น Stateful เพราะต้องกดสลับ tab / bottom nav
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// 8) state ของ HomePage
class _HomePageState extends State<HomePage> {
  // state เก็บว่า top tab ตอนนี้เลือกอันไหน
  TopTab _selectedTopTab = TopTab.forYou;

  // state เก็บว่า bottom nav ตอนนี้อยู่ index ไหน
  // 0 = หน้าแรก, 1 = แนะนำ, 2 = ดู, 3 = รายการของฉัน, 4 = โปรไฟล์
  int _selectedBottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    // 9) ตัดสินใจว่า body จะแสดงอะไรจาก bottom nav ก่อน
    //    - ถ้าเลือก index 4 → ไปหน้าโปรไฟล์
    //    - ถ้า index อื่น → ไปหน้า Home ปกติ (มี search + top tab)
    final Widget body = _selectedBottomIndex == 4
        ? const ProfileTabContent() // ใช้จาก profile_tab.dart
        : Column(
            children: [
              // === ส่วนบน: search bar + top tab bar ===
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSearchBar(),
                    const SizedBox(height: 12),
                    _buildTopTabBar(),
                  ],
                ),
              ),
              // === ส่วนล่าง: เนื้อหาแต่ละแท็บ (สำหรับคุณ/ใหม่ล่าสุด/...) ===
              Expanded(child: _buildTabBody()),
            ],
          );

    // 10) ใช้ Scaffold เป็นโครงหน้า
    return Scaffold(
      backgroundColor: const Color(0xFF101015), // สีพื้นหลังดำอมเทา
      bottomNavigationBar: _buildBottomNavBar(), // แถบล่าง
      body: SafeArea(child: body), // กันชนขอบจอ
    );
  }

  // --------------------------------------------------------------------------
  // 11) สร้างเนื้อหาของแต่ละ top-tab
  // --------------------------------------------------------------------------
  Widget _buildTabBody() {
    switch (_selectedTopTab) {
      case TopTab.forYou:
        // แท็บ "สำหรับคุณ" → ใช้ grid แบบที่ออกแบบไว้เดิม
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          children: [
            _buildForYouHeader(),
            const SizedBox(height: 16),
            _buildForYouGrid(),
          ],
        );
      case TopTab.latest:
        // แท็บ "ใหม่ล่าสุด" → เรียกหน้า LatestTabContent จากไฟล์ latest_tab.dart
        return const LatestTabContent();
      case TopTab.ranking:
        // แท็บ "อันดับ" → เรียกหน้า RankingTabContent จาก ranking_tab.dart
        return const RankingTabContent();
      case TopTab.category:
        // แท็บ "หมวดหมู่" → เรียกหน้า CategoryTabContent จาก category_tab.dart
        return const CategoryTabContent();
      case TopTab.vip:
        // แท็บ VIP ตอนนี้ยังไม่มี ดีไซน์ → ใส่ placeholder ไปก่อน
        return const Center(child: Text('ยังไม่ได้ทำหน้า VIP'));
    }
  }

  // --------------------------------------------------------------------------
  // 12) SEARCH BAR ด้านบน
  // --------------------------------------------------------------------------
  Widget _buildSearchBar() {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C22), // พื้นเทาเข้ม
        borderRadius: BorderRadius.circular(20), // มุมโค้ง
      ),
      child: Row(
        children: const [
          SizedBox(width: 12),
          Icon(Icons.search, color: Colors.white70, size: 20),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'ค้นหาซีรีส์ที่สนใจ', // ข้อความตัวอย่าง
                hintStyle: TextStyle(color: Colors.white54, fontSize: 14),
                border: InputBorder.none,
                isDense: true,
              ),
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          SizedBox(width: 12),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // 13) TOP TAB BAR ด้านบน ("สำหรับคุณ / ใหม่ล่าสุด / ...")
  // --------------------------------------------------------------------------
  Widget _buildTopTabBar() {
    return Row(
      children: [
        _TopTabItem(
          label: 'สำหรับคุณ',
          isActive: _selectedTopTab == TopTab.forYou,
          onTap: () {
            setState(() => _selectedTopTab = TopTab.forYou);
          },
        ),
        const SizedBox(width: 16),
        _TopTabItem(
          label: 'ใหม่ล่าสุด',
          isActive: _selectedTopTab == TopTab.latest,
          onTap: () {
            setState(() => _selectedTopTab = TopTab.latest);
          },
        ),
        const SizedBox(width: 16),
        _TopTabItem(
          label: 'อันดับ',
          isActive: _selectedTopTab == TopTab.ranking,
          onTap: () {
            setState(() => _selectedTopTab = TopTab.ranking);
          },
        ),
        const SizedBox(width: 16),
        _TopTabItem(
          label: 'หมวดหมู่',
          isActive: _selectedTopTab == TopTab.category,
          onTap: () {
            setState(() => _selectedTopTab = TopTab.category);
          },
        ),
        const SizedBox(width: 16),
        _TopTabItem(
          label: 'VIP',
          isActive: _selectedTopTab == TopTab.vip,
          onTap: () {
            setState(() => _selectedTopTab = TopTab.vip);
          },
        ),
      ],
    );
  }

  // --------------------------------------------------------------------------
  // 14) header ของแท็บ "สำหรับคุณ"
  // --------------------------------------------------------------------------
  Widget _buildForYouHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: const [
        Text(
          'สำหรับคุณ',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'ดูทั้งหมด',
          style: TextStyle(color: Colors.white70, fontSize: 13),
        ),
      ],
    );
  }

  // --------------------------------------------------------------------------
  // 15) GRID สำหรับแท็บ "สำหรับคุณ" (3 คอลัมน์)
  // --------------------------------------------------------------------------
  Widget _buildForYouGrid() {
    // ข้อมูล mock สำหรับแสดงใน grid
    final List<Map<String, String>> dramas = [
      {
        'title': 'โชคชะตาพบพาให้เจอ',
        'tag': 'มาแรง',
        'views': '10.6M',
        'image': 'https://picsum.photos/seed/for1/400/600',
      },
      {
        'title': 'รักออนไลน์ของว่าที่ซุปตาร์',
        'tag': 'มาแรง',
        'views': '645K',
        'image': 'https://picsum.photos/seed/for2/400/600',
      },
      {
        'title': 'กับดักใจในเงาแค้น',
        'tag': 'ที่นี่เท่านั้น',
        'views': '485K',
        'image': 'https://picsum.photos/seed/for3/400/600',
      },
      {
        'title': 'วุ่นรักสลับเตียง',
        'tag': 'พากย์ไทย',
        'views': '8.3M',
        'image': 'https://picsum.photos/seed/for4/400/600',
      },
      {
        'title': 'กลิ่นหอมอุบัติรัก',
        'tag': 'VIP',
        'views': '14.2M',
        'image': 'https://picsum.photos/seed/for5/400/600',
      },
      {
        'title': 'ด้วยรักเป็นสัญญา',
        'tag': 'มาแรง',
        'views': '3.4M',
        'image': 'httpsum.photos/seed/for6/400/600',
      },
    ];

    return GridView.count(
      crossAxisCount: 3, // 3 คอลัมน์
      childAspectRatio: 0.5, // การ์ดยาวแนวตั้ง
      crossAxisSpacing: 12,
      mainAxisSpacing: 16,
      shrinkWrap: true, // ให้ grid สูงเท่าที่ต้องใช้
      physics: const NeverScrollableScrollPhysics(), // scroll ใช้ ListView แม่
      children: dramas
          .map(
            (item) => _DramaCard(
              title: item['title']!,
              tag: item['tag']!,
              views: item['views']!,
              imageUrl: item['image']!,
            ),
          )
          .toList(),
    );
  }

  // --------------------------------------------------------------------------
  // 16) BOTTOM NAVIGATION BAR
  // --------------------------------------------------------------------------
  Widget _buildBottomNavBar() {
    return Container(
      color: const Color(0xFF181820),
      padding: const EdgeInsets.only(top: 6, bottom: 8),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _BottomNavItem(
              icon: Icons.home_filled,
              label: 'หน้าแรก',
              isActive: _selectedBottomIndex == 0,
              onTap: () {
                setState(() {
                  _selectedBottomIndex = 0;
                  _selectedTopTab = TopTab.forYou;
                });
              },
            ),
            _BottomNavItem(
              icon: Icons.play_circle_outline,
              label: 'แนะนำ',
              isActive: _selectedBottomIndex == 1,
              onTap: () {
                setState(() {
                  _selectedBottomIndex = 1;
                  _selectedTopTab = TopTab.forYou;
                });
              },
            ),
            _BottomNavItem(
              icon: Icons.ondemand_video,
              label: 'ดู',
              isCenter: true, // ปุ่มกลาง
              isActive: _selectedBottomIndex == 2,
              onTap: () {
                setState(() {
                  _selectedBottomIndex = 2;
                  _selectedTopTab = TopTab.forYou;
                });
              },
            ),
            _BottomNavItem(
              icon: Icons.list_alt,
              label: 'รายการของฉัน',
              isActive: _selectedBottomIndex == 3,
              onTap: () {
                setState(() {
                  _selectedBottomIndex = 3;
                  _selectedTopTab = TopTab.forYou;
                });
              },
            ),
            _BottomNavItem(
              icon: Icons.person_outline,
              label: 'โปรไฟล์',
              isActive: _selectedBottomIndex == 4,
              onTap: () {
                setState(() {
                  _selectedBottomIndex = 4; // ไปหน้าโปรไฟล์
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// 17) WIDGET ย่อย: TOP TAB ITEM
// ============================================================================
class _TopTabItem extends StatelessWidget {
  final String label; // ชื่อแท็บ
  final bool isActive; // เป็นแท็บที่เลือกอยู่หรือไม่
  final VoidCallback onTap; // ฟังก์ชันเรียกเมื่อกดแท็บ

  const _TopTabItem({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap, // เมื่อกด → เรียก callback
      behavior: HitTestBehavior.opaque, // ให้ tap ง่ายขึ้น
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.white70,
              fontSize: 14,
              fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            width: isActive ? 28 : 0, // ถ้า active ให้มีเส้น, ไม่ active = 0
            height: 3,
            decoration: BoxDecoration(
              color: const Color(0xFFFF0066),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 18) WIDGET ย่อย: การ์ดแต่ละเรื่องใน grid
// ============================================================================
class _DramaCard extends StatelessWidget {
  final String title;
  final String tag;
  final String views;
  final String imageUrl;

  const _DramaCard({
    required this.title,
    required this.tag,
    required this.views,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.network(imageUrl, fit: BoxFit.cover),
                // gradient ท้ายรูป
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
                        color: Colors.white,
                        size: 14,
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
        Text(
          title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}

// ============================================================================
// 19) WIDGET ย่อย: ปุ่ม BOTTOM NAV แต่ละอัน
// ============================================================================
class _BottomNavItem extends StatelessWidget {
  final IconData icon; // ไอคอน
  final String label; // ข้อความใต้ไอคอน
  final bool isActive; // กดอยู่หรือไม่
  final bool isCenter; // เป็นปุ่มกลางหรือเปล่า (ทำเป็นปุ่มกลมใหญ่)
  final VoidCallback onTap; // ฟังก์ชันตอนกด

  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
    this.isCenter = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isCenter) {
      // ปุ่มกลางพิเศษ (วงกลมสีชมพู)
      return GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFFF0066),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Icon(icon, color: Colors.white, size: 30),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 11),
            ),
          ],
        ),
      );
    }

    // ปุ่มทั่วไป
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? const Color(0xFFFF0066) : Colors.white70,
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isActive ? Colors.white : Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
