import 'package:flutter/material.dart';

class ProfileTabContent extends StatelessWidget {
  const ProfileTabContent({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        _buildHeaderCard(),
        const SizedBox(height: 24),
        _buildMenuItem('ประวัติการรับชม'),
        _buildMenuItem('เติมเงิน'),
        _buildMenuItem('กระเป๋าเงินของฉัน'),
        _buildMenuItem('สิทธิประโยชน์ของฉัน', badgeText: '+10'),
        _buildMenuItem('ภาษา', trailingText: 'ภาษาไทย'),
        _buildMenuItem('โหลดดูออฟไลน์ได้'),
        _buildMenuItem('ความช่วยเหลือ'),
        _buildMenuItem('การตั้งค่า'),
      ],
    );
  }

  // การ์ดส่วนบน (avatar + การ์ด VIP สีเหลือง)
  Widget _buildHeaderCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF181820),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // แถวบนสุด: avatar + "เข้าสู่ระบบ >" + ID + กำลังติดตาม
          Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Colors.white24,
                child: Icon(Icons.person, color: Colors.white70, size: 28),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Row(
                      children: [
                        Text(
                          'เข้าสู่ระบบ',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.chevron_right,
                          color: Colors.white70,
                          size: 20,
                        ),
                      ],
                    ),
                    SizedBox(height: 2),
                    Text(
                      'ID 3412271717 | กำลังติดตาม 0',
                      style: TextStyle(color: Colors.white60, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // การ์ดสมัคร VIP สีเหลือง
          _buildVipCard(),
        ],
      ),
    );
  }

  // การ์ด VIP สีเหลือง
  Widget _buildVipCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE0A8),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // แถวบน: ข้อความ + ปุ่มส่วนลด/สมัคร
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Text(
                  'สมัคร VIP\nรับสิทธิพิเศษดังต่อไปนี้:',
                  style: TextStyle(
                    color: Color(0xFF4A3215),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF0066),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'ส่วนลด 40%',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF5A3011),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'สมัคร',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          // แถวล่าง: icon สิทธิ์ต่าง ๆ
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              _VipBenefitItem(
                icon: Icons.play_circle_outline,
                label: 'ดูฟรีทุกเรื่อง',
              ),
              _VipBenefitItem(
                icon: Icons.download_outlined,
                label: 'โหลดดูออฟไลน์ได้',
              ),
              _VipBenefitItem(
                icon: Icons.high_quality,
                label: 'ความคมชัด 1080p',
              ),
              _VipBenefitItem(
                icon: Icons.card_giftcard,
                label: 'รางวัลพอยท์รายวัน',
              ),
            ],
          ),
        ],
      ),
    );
  }

  // รายการเมนูด้านล่างแต่ละแถว
  Widget _buildMenuItem(
    String title, {
    String? trailingText,
    String? badgeText,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Color(0xFF2A2A30), width: 0.6),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          if (trailingText != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Text(
                trailingText,
                style: const TextStyle(color: Colors.white60, fontSize: 13),
              ),
            ),
          if (badgeText != null)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFF0066),
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                badgeText,
                style: const TextStyle(color: Colors.white, fontSize: 11),
              ),
            ),
          const SizedBox(width: 4),
          const Icon(Icons.chevron_right, color: Colors.white38, size: 18),
        ],
      ),
    );
  }
}

// widget ย่อยโชว์สิทธิ์ VIP แต่ละอันด้านล่างการ์ด
class _VipBenefitItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _VipBenefitItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF5A3011)),
        const SizedBox(height: 4),
        SizedBox(
          width: 70,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF5A3011), fontSize: 11),
          ),
        ),
      ],
    );
  }
}
