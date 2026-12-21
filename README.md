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
- ข้อมูลรายการและงบประมาณอยู่ใน localStorage ของเว็บไซต์/เว็บแอปในเครื่อง ไม่มี backend, tracking หรือการส่งธุรกรรมไป hosting
- การติดตั้งแยกเครื่องไม่มี iCloud sync; ส่งออก JSON ไป Files แล้วนำเข้าอีกเครื่องเพื่อรวมข้อมูลตาม ID (รายการซ้ำใช้ค่าจากไฟล์ที่นำเข้า; การลบรายการไม่ได้ซิงก์)
- การลบเว็บไซต์หรือข้อมูลของ Safari/เว็บแอปอาจทำให้ข้อมูลสูญหาย ควรสำรอง JSON เป็นระยะ และเก็บไฟล์สำรองไว้ในที่ส่วนตัว
- CSV สำหรับวิเคราะห์ข้อมูลใน Excel/Numbers; JSON สำหรับสำรองและนำกลับเข้าแอป
- ยอดคงเหลือคือรายรับลบรายจ่ายของเดือนที่เลือก ไม่ใช่ยอดคงเหลือบัญชีธนาคาร
- งบประมาณตั้งแยกแต่ละเดือน; หมวดหมู่เป็นชุดที่กำหนดไว้

## สถานะทดสอบ
ตรวจ syntax ของ JavaScript ทั้งหน้าและ service worker; ทดสอบการเพิ่ม แก้ไข ลบ คำนวณงบ ค้นหา กรอง เปลี่ยนเดือน CSV, JSON และ layout ที่ 390 และ 1024 พิกเซลใน Chromium ด้วย storage จำลอง เนื่องจากระบบทดสอบบล็อกการนำทางไปเว็บไซต์ จึงยังไม่ได้ทดสอบ service worker, storage จริง, Safari/iOS/iPadOS หรือการติดตั้งบน Home Screen
