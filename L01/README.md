# L01 · ติดตั้งเครื่องมือและ Dart พื้นฐาน

สัปดาห์ที่ 1 · เกณฑ์คะแนนตาม Syllabus (อาจารย์แจ้งจุดตรวจในคาบ)

## ข้อมูลเครื่อง

- **Flutter version** (ผลจาก `flutter --version`):
- **ระบบปฏิบัติการ**: Windows 11 / Windows 10 / macOS
- **ใช้เครื่อง**: โน้ตบุ๊กส่วนตัว / เครื่อง Lab
- **รันแอปบน**: Chrome / Emulator / มือถือจริง

## Checklist การติดตั้ง (ติ๊กโดยแก้ `[ ]` เป็น `[x]`)

- [ ] Flutter SDK (`flutter --version` ขึ้นเลขเวอร์ชัน)
- [ ] VS Code + extension Flutter
- [ ] Git (`git --version` ขึ้นเลขเวอร์ชัน)
- [ ] `flutter doctor` ขึ้น ✓ ที่ Flutter, Windows Version และ Chrome
- [ ] Android Studio + Android SDK Command-line Tools (ช่วง B)

## สิ่งที่ต้องมีในโฟลเดอร์ L01 ตอนส่ง

| ไฟล์ / โฟลเดอร์ | เนื้อหา |
| --- | --- |
| `week01.dart` | คำตอบตามโจทย์ในสไลด์ (ข้อ Core ทุกคนต้องทำ · ข้อ Stretch ทำเพิ่มได้) รันผ่านไม่มี error |
| `week01_hello/` | โปรเจกต์จาก `flutter create week01_hello` และแก้ข้อความใน `lib/main.dart` อย่างน้อย 1 จุด |
| `doctor.png` | สกรีนช็อตผล `flutter doctor` |
| `README.md` | ไฟล์นี้ กรอกครบทุกหัวข้อ |

## ผลการทดสอบ

1. วางผลลัพธ์ทั้งหมดที่ได้จากการกด Run `week01.dart` ลงในกล่องด้านล่าง

```text
Running pub get in /
Resolving dependencies...
Downloading packages...
  material_color_utilities 0.13.0 (0.13.1 available)
  test_api 0.7.14 (0.7.15 available)
  vector_math 2.4.3 (2.4.4 available)
Got dependencies!
3 packages have newer versions incompatible with dependency constraints.
Try `dart pub outdated` for more information.
Compiling and running lib/main.dart (flutter)...
[app] Injecting <script> tag. Using callback.
[app] Starting application from main method in: package:counter_app/main.dart.flutter-wrapper.dart.
[app] --- ข้อ 1 ---
[app] 20.76
[app] 25.88
[app] --- ข้อ 2 ---
[app] 83.17
[app] 95
[app] 95
[app] --- ข้อ 3 ---
[app] [Mint, Ploy, Beam]
[app] --- ข้อ 4 ---
[app] 0
[app] 4
[app] --- ข้อ 5 (Stretch) ---
[app] [แล็ปท็อป, จอมอนิเตอร์, คีย์บอร์ด]
Compiling and restarting lib/main.dart (flutter)...
[app] Hot restarting application from main method in: package:counter_app/main.dart.flutter-wrapper.dart (generation: 1).
[app] --- ข้อ 1 ---
[app] 20.76
[app] 25.88
[app] --- ข้อ 2 ---
[app] 83.17
[app] 95
[app] 95
[app] --- ข้อ 3 ---
[app] [Mint, Ploy, Beam]
[app] --- ข้อ 4 ---
[app] 0
[app] 4
[app] --- ข้อ 5 (Stretch) ---
[app] [แล็ปท็อป, จอมอนิเตอร์, คีย์บอร์ด]
(วางผลลัพธ์ตรงนี้)
```

2. ทดสอบเพิ่มเองอย่างน้อย 1 กรณีที่ข้อมูลผิดปกติ เช่น ส่ง list ว่าง `[]` ให้ `average` หรือส่ง `''` ให้ `nicknameLength` แล้วบันทึกผล

- **กรณีที่ทดสอบ**:
- **ผลที่ได้**:
- **ตรงกับที่คิดไว้ไหม เพราะอะไร**:

## อธิบายด้วยคำของตัวเอง (ข้อละ 3–5 บรรทัด)

1. ถ้าเขียน `nickname!.length` แล้ว `nickname` เป็น `null` จริงๆ จะเกิดอะไรขึ้น และทำไมข้อ 4 ใช้ `?.` กับ `??` แทน

   ตอบ:ใช้เรียก ? = .length เฉพาะตอนที่ nickname ไม่เป็น null เท่านั้น
             ?? =ใช้กำหนดค่าสำรอง หากฝั่งซ้ายเป็น null เช่น nickname?.length ?? 0 จะได้เลข 0 แทน


2. ในข้อ 3 `.where()` กับ `.map()` ทำหน้าที่ต่างกันอย่างไร และทำไมต้องปิดท้ายด้วย `.toList()`

   ตอบ: .where(): คัดเลือกเฉพาะสมาชิกที่ตรงตามเงื่อนไขที่กำหนด 
         .map(): นำสมาชิกทุกตัวมาผ่านกระบวนการแก้ไขหรือเปลี่ยนชนิดข้อมูล
         .toList(): ทั้ง .where() และ .map() จะคืนค่ากลับมาเป็นข้อมูลชนิด , เพื่อแปลงกลับให้เป็น List 


## 3 บรรทัดว่าติดตรงไหนมากที่สุด

ถ้าไม่ติดอะไรเลย ให้เขียนว่าขั้นตอนไหนใช้เวลานานที่สุด

1.ข้อ 3
2.ข้อ 4
3.ข้อ 5

## การใช้ AI ใน Lab นี้

ข้อ 5 ให้ AI แนะนำนิดหน่อย

ระดับที่อนุญาต: **AI-1** — ให้ AI อธิบายแนวคิดหรือช่วยหาสาเหตุ error ได้ แต่**โค้ดคำตอบต้องพิมพ์เอง** และต้องตรวจคำแนะนำของ AI กับเอกสารทางการก่อนแก้

จดทุกครั้งที่ใช้ ถ้าไม่ได้ใช้เลย ให้เขียนว่า "ไม่ได้ใช้ AI ใน Lab นี้" พร้อมเหตุผลสั้นๆ

| ครั้งที่ | เครื่องมือ | ปัญหา | Prompt (คัดลอกข้อความที่พิมพ์จริง) | ผลที่ได้ | ตรวจ / แก้เอง |
| --- | --- | --- | --- | --- | --- |
| ตัวอย่าง | Gemini | `flutter doctor` ขึ้น `cmdline-tools component is missing` | วางผล doctor แล้วขอให้อธิบายบรรทัดที่ขึ้น ✗ และเรียงขั้นตอนแก้ | บอกให้ติ๊ก Command-line Tools ใน SDK Manager | AI บอกให้ใช้ `sdkmanager` แต่เครื่องยังไม่มีคำสั่งนี้ เลยติ๊กผ่านหน้าจอ SDK Manager แทน |
| 1 | | | | | |
