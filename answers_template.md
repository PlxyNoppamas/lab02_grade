# Lab L2 · answers.md (TH)

ชื่อ-สกุล: นางสาวนพมาศ ปานเพชร
รหัสนักศึกษา: 67113084
ลิงก์ repo: https://github.com/PlxyNoppamas/lab02_grade.git

## Q1 · ลำดับเงื่อนไข
ทำไม if ใน `gradeFor()` ต้องเรียงจาก A ลงมา? ถ้าย้าย `if (score >= 50) return 'D';` ขึ้นเป็นบรรทัดแรก `gradeFor(85)` จะได้อะไร? และทำไมคะแนน 101 ต้อง throw แทนการคืน F?
ตอบ 1. เพราะคำสั่ง if ทำงานไล่จากบนลงล่างและคืนค่า (return) ทันทีที่เจอเงื่อนไขแรกที่เป็นจริง (Short-circuit) การตรวจช่วงคะแนนที่สูงที่สุด (>= 80) ก่อนจึงเป็นการคัดกรองเกรดสูงสุดออกก่อน แล้วค่อยไล่ตรวจสอบช่วงคะแนนที่รองลงมาตามลำดับ
2.จะได้ 'D' เพราะ 85 >= 50 เป็นจริงตั้งแต่เงื่อนไขแรก ฟังก์ชันจึง return 'D'; ออกไปทันทีโดยไม่ไปตรวจเงื่อนไข score >= 80 ด้านล่าง
3.คะแนนเต็มอยู่ในช่วง 0–100 ค่า 101 จึงเป็นข้อมูลนำเข้าที่ผิดพลาด (Invalid input) ไม่ใช่การสอบตก การโยน RangeError ช่วยแจ้งเตือนบั๊กหรือความผิดพลาด ของข้อมูล ตั้งแต่ต้นทางแทนที่จะเดาเกรด 'F' ซึ่งจะทำให้ผลลัพธ์และเกรดเฉลี่ยผิดเพี้ยนโดยไม่รู้ตัว

## Q2 · null safety
ทำไม `nickname` เป็น `String?` แต่ `name` เป็น `String`? `nickname ?? name` ให้ค่าอะไรกับนักศึกษาแต่ละคนในแอปของคุณ?
ตอบ ในคลาส Student กำหนดให้ name เป็น String (non-nullable) เพราะนักศึกษาทุกคนต้องมีชื่อหลักเป็นข้อมูลบังคับเสมอ ส่วน nickname เป็น String? (nullable) เพราะนักศึกษาบางคนอาจไม่มีชื่อเล่นหรือไม่ได้กรอกค่านี้ จึงอนุญาตให้เป็น null ได้ และ ถ้า nickname ไม่เป็น null จะคืนค่า nickname แต่ถ้า nickname เป็น null จะ fallback ไปใช้ค่า name แทน ทำให้ displayName มีค่าเป็น String ที่พร้อมแสดงผลเสมอ 
ค่าที่ได้กับนักศึกษาแต่ละคนในแอป:
    Nok (nickname: 'Nok', name: 'Nok') → ได้ 'Nok'
    Chai (nickname: 'Chai', name: 'Chaiwat') → ได้ 'Chai' (ใช้ nickname แทนชื่อเต็ม)
    คนที่มีชื่อยาวและ nickname: null (เช่น 'Supitcha Longname Student Example' หรือ 'Somchai Longname Student Example') → ได้ค่าจาก name เพราะ nickname เป็น null

## Q3 · Layout
ตอนลบ `Expanded` รอบชื่อ คุณเห็นอะไร (คัดลอกข้อความ error) และเพราะอะไร? `LayoutBuilder` ใช้ค่าอะไรเลือก Row หรือ Column และทำไมดีกว่ากำหนดความกว้างตายตัว?
ตอบ ข้อความ error :  A RenderFlex overflowed by 16 pixels on the right.
                    Row Row:file:///D:/Study/P.3-2/COE67-332/Lab2/lab02_grade/lib/main.dart:79:16
    เห็น: แถบสีเหลืองสลับดำด้านขวาของการ์ด
    เพราะอะไร: Row ไม่จำกัดความกว้างแนวนอนของลูก ทำให้ Column ที่มีข้อความชื่อยาวใช้พื้นที่ตามขนาดจริงจนเกินขอบเขตของการ์ด เมื่อใส่ Expanded กลับเข้าไป จะบังคับให้ใช้เฉพาะพื้นที่แนวนอนที่เหลือใน Row จึงตัดขึ้นบรรทัดใหม่ได้โดยไม่ล้น
    ค่าที่ใช้เลือก: ใช้ box.maxWidth จาก BoxConstraints เปรียบเทียบกับค่า breakpoint (600) โดยถ้า box.maxWidth > breakpoint จะคืน Row และถ้าไม่ใช่จะคืน Column
    ทำไมดีกว่ากำหนดความกว้างตายตัว: เพราะใช้ความกว้างจริงของพื้นที่ layout ณ ตอนนั้น (เช่น เมื่อหมุนจอหรือเปลี่ยนขนาดหน้าต่าง) จึงปรับตามพื้นที่จริงได้แม่นยำกว่า

## ตารางทดสอบ

| ประเภท | input หรือการกระทำ | ผลที่คาดหวัง | ผลจริง |
|---|---|---|---|
| Normal | score ของ Nok = 85 (ค่าเดิม) | วงกลมแสดง A | |
| Boundary | แก้เป็น 80 แล้วกด r | A | |
| Boundary | แก้เป็น 79.9 แล้วกด r | B+ | |
| Boundary | แก้เป็น 49.9 แล้วกด r | F | |
| Failure | แก้เป็น 101 แล้วกด r | จอแดง RangeError (แล้วแก้กลับเป็น 85) | |
| Layout | หมุนจอเป็นแนวนอน | การ์ด 3 ใบในแถวเดียว ชื่อยาวขึ้นบรรทัดใหม่ ไม่มีแถบเหลืองดำ | |
| Automated | `flutter test` | “All tests passed!” | |

## การใช้ AI
(ใช้ AI ไหม ตัวไหน ใช้ทำอะไร · ไม่ใช้ เขียนว่า “ไม่ใช้”)
ตอบ ใช้ Ai ใช้ในการแนะนำแนวทางและตรวจสอบความถูกต้อง
---

# Lab L2 · answers.md (EN)

Name: 
Student ID: 
Repo link: 

## Q1 · Order of checks
Why must the ifs in `gradeFor()` go from A down? If `if (score >= 50) return 'D';` were the first check, what would `gradeFor(85)` return? And why does 101 throw instead of returning F?


## Q2 · null safety
Why is `nickname` a `String?` but `name` a `String`? What does `nickname ?? name` give for each student in your app?


## Q3 · Layout
When you removed the `Expanded` around the name, what did you see (copy the error text), and why? What value does `LayoutBuilder` use to pick Row or Column, and why is that better than a fixed width?


## Test table

| Type | Input or action | Expected | Actual |
|---|---|---|---|
| Normal | Nok’s score = 85 (as given) | the circle shows A |  |
| Boundary | change it to 80, press r | A |  |
| Boundary | change it to 79.9, press r | B+ |  |
| Boundary | change it to 49.9, press r | F |  |
| Failure | change it to 101, press r | red screen, RangeError (then set it back to 85) |  |
| Layout | rotate to landscape | 3 cards in one row, the long name wraps, no stripes |  |
| Automated | `flutter test` | “All tests passed!” |  |

## AI use
(Did you use AI? Which tool, and for what? If not, write “none”.)
