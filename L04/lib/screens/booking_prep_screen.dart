// L04 · screens/booking_prep_screen.dart — หน้าเตรียมจองห้อง (ข้อ 3 · 4 · 5 เขียนเองจากสเปก)
// ชื่อ-สกุล: ______________________  รหัสนักศึกษา: ____________
import 'package:material_ui/material_ui.dart';

import '../app_style.dart';
import '../models/room.dart';

// ข้อ 3 import info_row.dart ใต้บรรทัดนี้

// ห้องที่กำลังจะจอง (ให้มาแล้ว ไม่ต้องแก้)
const kRoom = Room(name: 'ห้อง A301', capacity: 12, pricePerHour: 150.0);

class BookingPrepScreen extends StatefulWidget {
  const BookingPrepScreen({super.key});

  @override
  State<BookingPrepScreen> createState() => _BookingPrepScreenState();
}

class _BookingPrepScreenState extends State<BookingPrepScreen> {
  // ข้อ 4 ตัวแปรจำนวนผู้เข้าร่วม
  // ข้อ 5 controller ของช่องชื่อผู้จอง + dispose

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เตรียมจองห้อง')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ข้อ 3 แทน Row 3 ชุดนี้ด้วย InfoRow
            const Row(
              children: [
                Icon(Icons.meeting_room_outlined, color: AppColors.primary),
                SizedBox(width: 12),
                Text('ห้องประชุม', style: AppText.subtitle),
                Spacer(),
                Text('ห้อง A301', style: AppText.label),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Icon(Icons.people_outline, color: AppColors.primary),
                SizedBox(width: 12),
                Text('ความจุ', style: AppText.subtitle),
                Spacer(),
                Text('12 คน', style: AppText.label),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              children: [
                Icon(Icons.payments_outlined, color: AppColors.primary),
                SizedBox(width: 12),
                Text('ราคา', style: AppText.subtitle),
                Spacer(),
                Text('150.00 บาท/ชม.', style: AppText.label),
              ],
            ),

            const Divider(height: 40),
            // ข้อ 4 แถวปุ่มลด - จำนวน - ปุ่มเพิ่ม และข้อความใต้แถว
            const Text('จำนวนผู้เข้าร่วม', style: AppText.label),

            const Divider(height: 40),
            // ข้อ 5 ช่องชื่อผู้จอง + ข้อความนับตัวอักษร + ปุ่มเริ่มใหม่
          ],
        ),
      ),
    );
  }
}
