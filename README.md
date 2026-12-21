# Folio — Money Journal
เว็บแอปภาษาไทยสำหรับบันทึกรายรับ–รายจ่าย (THB) บน iPhone, iPad และคอมพิวเตอร์ ไม่ต้องติดตั้ง dependencies

## เริ่มต้นบน Mac
1. แตก ZIP แล้วเปิดโฟลเดอร์ `folio-money` ใน Terminal
2. รัน `python3 -m http.server 8000`
3. เปิด http://localhost:8000 ใน Safari หรือ Chrome

## ติดตั้งบน iPhone / iPad
1. นำไฟล์ทั้งหมดในโฟลเดอร์นี้ขึ้น static HTTPS hosting เช่น GitHub Pages (อย่าอัปโหลดไฟล์สำรองธุรกรรม)
2. ใน GitHub: Settings → Pages → Deploy from a branch → main → /(root) → Save (หากเผยแพร่จาก main)
3. เปิด URL ที่ระบบเผยแพร่ด้วย Safari บนอุปกรณ์แต่ละเครื่อง
4. Share → Add to Home Screen → เปิด Open as Web App (หากมีตัวเลือก) → Add
5. เปิดแอปออนไลน์ครั้งแรกเพื่อให้ service worker เตรียมไฟล์ offline

Apple: https://support.apple.com/guide/iphone/iphea86e5236/ios
Apple iPad: https://support.apple.com/guide/ipad/ipad8f1f7a29/ipados
GitHub Pages: https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site

## ข้อมูลและความเป็นส่วนตัว
- โหมด Local: รายการและงบอยู่ใน localStorage ของแต่ละเครื่อง ไม่มีการส่งข้อมูลไป GitHub Pages
- โหมด Cloud: เมื่อเชื่อม Supabase และเข้าสู่ระบบ ข้อมูลบัญชีจะเก็บในฐานข้อมูลและสำเนาในเครื่อง แยกจากข้อมูล Local; ไม่ใช่ iCloud และสำเนาในเครื่องไม่ได้เข้ารหัสแยก
- ซิงก์เมื่อออนไลน์และแอปเปิดอยู่ โดยตรวจ revision และรวมการแก้ไขตาม ID; หากชนกันจะหยุดเพื่อให้เลือก ไม่ซิงก์เบื้องหลังเมื่อปิดแอป
- การลบเว็บไซต์หรือข้อมูลของ Safari/เว็บแอปอาจทำให้ข้อมูลสูญหาย ควรสำรอง JSON เป็นระยะ และเก็บไฟล์สำรองไว้ในที่ส่วนตัว
- CSV สำหรับวิเคราะห์ข้อมูลใน Excel/Numbers; JSON สำหรับสำรองและนำกลับเข้าแอป
- ยอดคงเหลือคือรายรับลบรายจ่ายของเดือนที่เลือก ไม่ใช่ยอดคงเหลือบัญชีธนาคาร
- งบประมาณตั้งแยกแต่ละเดือน; หมวดหมู่เป็นชุดที่กำหนดไว้

## สถานะทดสอบ
ตรวจ syntax ของ JavaScript ทั้งหน้าและ service worker; ทดสอบการเพิ่ม แก้ไข ลบ คำนวณงบ ค้นหา กรอง เปลี่ยนเดือน CSV, JSON และ layout ที่ 390 และ 1024 พิกเซลใน Chromium ด้วย storage จำลอง เนื่องจากระบบทดสอบบล็อกการนำทางไปเว็บไซต์ จึงยังไม่ได้ทดสอบ service worker, storage จริง, Safari/iOS/iPadOS หรือการติดตั้งบน Home Screen

## Cloud Sync V1.3 — การตั้งค่า
1. Project `folio-money` ถูกสร้างและใช้ schema `supabase/cloud-schema.sql` แล้ว ไม่ต้องรัน SQL ซ้ำ
2. ตรวจสอบการตั้งค่า Auth ใน Supabase Dashboard (Email provider, Site URL และอีเมลยืนยัน) ให้ตรงกับ https://barameeee.github.io/Forlio/ ก่อนใช้งานจริง
3. เปิด Folio → Cloud Sync (Project URL และ publishable key ตั้งไว้ในแอปแล้ว) ห้ามใช้ secret/service_role key
4. สร้างบัญชีและยืนยันอีเมลตามที่ระบบกำหนด จากนั้นเข้าสู่บัญชีเดียวกันในทุกอุปกรณ์
5. สำรอง JSON จากทุกอุปกรณ์ก่อนย้ายข้อมูล กดคัดลอกข้อมูล Local เดิมเข้าบัญชีโดยตั้งใจเพียงครั้งเดียวต่อชุดข้อมูล; รายการที่สร้างแยกเครื่องอาจมี ID ต่างกันแม้ดูเหมือนกัน ต้องตรวจรายการซ้ำด้วยตนเอง
6. ตรวจยอดและสถานะซิงก์ก่อนเลิกใช้ข้อมูล Local; ไม่ลบต้นฉบับอัตโนมัติ

สถานะ V1.3: ตรวจ syntax และทดสอบฟังก์ชันรวมข้อมูล/ตรวจ conflict แบบแยกส่วนแล้ว ยังไม่ได้ทดสอบ backend จริงหรือ Safari/iOS/iPadOS จนกว่าจะสร้าง Project และทดสอบด้วยบัญชีจริง
