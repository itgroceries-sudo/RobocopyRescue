<p align="center">
  <img src="https://github.com/user-attachments/assets/39be058a-ba0d-468a-b2e5-67b83ae8af15" alt="Tab 1 - User Profile Rescue" style="width: 48%; height: 360px; object-fit: contain; background: #181818; border-radius: 6px;" />
  <img src="https://github.com/user-attachments/assets/ec86627f-7c8f-44a0-ad24-d3864dddaa85" alt="Tab 2 - FastCopy Mode" style="width: 48%; height: 360px; object-fit: contain; background: #181818; border-radius: 6px;" />
</p>

# Robocopy Data Rescue (No Safe Mode)

เครื่องมือ GUI (PowerShell WPF) แบบ **One-Liner** ที่รวม **2 โหมดหลัก** ไว้ในหน้าต่างเดียว — สำหรับดึงข้อมูลออกจากโฟลเดอร์ `Users` ของฮาร์ดดิสก์/Windows เก่าที่ติดสิทธิ์ **Permission** โดยไม่ต้องรีสตาร์ทเข้า Safe Mode และมีโหมด **FastCopy Mode** สำหรับงานก๊อปปี้/คัดกรองข้อมูลขนาดใหญ่ด้วยเอนจิน `Robocopy`

---

## 📌 ที่มาของโปรเจกต์ (Background)

**เคยประสบปัญหานี้ไหม?** เวลาถอดฮาร์ดดิสก์หรือ SSD จากเครื่องเก่ามาเสียบกับอีกเครื่องเพื่อ Backup ข้อมูลในโฟลเดอร์ `Users` แล้วดันติดล็อก **Access Denied / Permission** จนเปิดเข้าไปก๊อปปี้ไฟล์ไม่ได้

1. **ต้องเสียเวลาโหลดหรือพกโปรแกรมเสริม:** หลายครั้งต้องไปหาโหลดโปรแกรมอย่าง `Explorer++` หรือต้องมานั่งรอ Take Ownership ทีละโฟลเดอร์ซึ่งช้ามากเมื่อเจอไฟล์จำนวนเยอะๆ หรือข้อมูลระดับหลายร้อย GB
2. **ใช้ Notepad แทนได้ แต่พลังยังสู้ไม่ได้:** จริงอยู่ที่เราสามารถใช้ทริคเปิด **Notepad แบบ Run as Administrator** แล้วกด `Ctrl + O` เพื่อทะลุสิทธิ์เข้าไปก๊อปปี้ไฟล์ได้ แต่ความเร็วในการก๊อปปี้ไฟล์ขนาดใหญ่และความเสถียรในการจัดการไฟล์ระบบ ก็ยังสู้พลังของ **Robocopy** ไม่ได้
3. **และนี่คือตัวเลือกที่ดีที่สุด:** โปรเจกต์ **Robocopy Data Rescue** จึงถูกสร้างขึ้นมาเพื่อรวมข้อดีของทั้ง 2 วิธีไว้ในหน้าต่างเดียว — ใช้พลังของ `Robocopy /ZB` ในการทะลุสิทธิ์และก๊อปปี้ความเร็วสูงแบบเลือกโฟลเดอร์ได้ พร้อมปุ่มลัดเปิด **Admin Notepad**, ปุ่ม **Save As .cmd** สำหรับสร้างไฟล์รันออฟไลน์ และ **Tab 2: FastCopy Mode** สำหรับคัดกรองไฟล์ใหญ่/เล็กและควบคุมความเร็วบนฮาร์ดดิสก์เก่าได้ยืดหยุ่นยิ่งขึ้น

---

## ✨ คุณสมบัติ (Features)

- **Dual-Tab Interface:**
  - **Tab 1 — User Profile Rescue:** เน้นกู้โปรไฟล์ `Users` จาก Windows เก่าอย่างรวดเร็ว
  - **Tab 2 — FastCopy Mode:** หน้าตาและการทำงานถอดแบบมาจาก FastCopy โดยใช้เอนจิน `Robocopy` ด้านหลัง
- **Auto-Scan Windows & Users:** สแกนหาไดรฟ์ที่มีโฟลเดอร์ `Windows` และ `Users` ให้อัตโนมัติ โดยเรียงลำดับไดรฟ์ภายนอก (ไม่ใช่ไดรฟ์ `C:`) ขึ้นมาให้เลือกก่อน พร้อมตัดโฟลเดอร์ระบบ (`Public`, `Default`) ออกให้เรียบร้อย
- **Auto Backup Folder (`BAK-DD-MM-YY`):** สร้างและตั้งชื่อโฟลเดอร์ปลายทางตามวันที่ปัจจุบันให้อัตโนมัติ (เช่น `D:\BAK-01-12-26`) ช่วยจัดระเบียบงานช่างได้ง่ายขึ้น
- **Save As .cmd (Offline Ready):** บันทึกสคริปต์เป็นไฟล์ `.cmd` แบบเติมหัว Hybrid Batch และจัดการ Encoding ให้พร้อมดับเบิลคลิกรันได้ทันทีโดยไม่ต้องรอโหลดจาก GitHub หรือติดปัญหา BOM
- **FastCopy Mode Controls (Tab 2):**
  - รองรับหลาย Source ทั้งไฟล์และโฟลเดอร์ (`File...`, `Source`, `DestDir`)
  - เลือกโหมดการทำงานได้หลากหลาย เช่น `Diff (No Overwrite)`, `Diff (Size/Date)`, `Diff (Newer)`, `Copy (Overwrite all)`, `Sync (Size/Date)`, `Move (Overwrite all)` และ `Delete All`
  - กรองไฟล์ด้วย `Include`, `Exclude`, `MinSize` และ `MaxSize` (เช่น `500MB`, `2GB`) เพื่อดึงไฟล์เล็ก/เอกสารก่อนแล้วค่อยเก็บไฟล์ใหญ่ทีหลัง
  - รองรับ `Buffer (MB)` (แปลงเป็น `/MT`), `ACL`, `AltStream`, `Verify`, `Skip Empty Dir`, `Wipe & Delete`, `/ZB Mode` และ **`Low Speed (HDD Safe)`** (`/MT:1` + `/IPG:20`) ช่วยถนอมฮาร์ดดิสก์ 3.5" / 2.5" ที่ช้าหรือร้อนระหว่างโอนข้อมูลขนาดใหญ่
  - แสดงสถิติ `TotalFiles`, `TotalSize`, `TotalTime`, `TransRate`, `FileRate`, `ErrFiles` พร้อม Log แบบ Real-time และปุ่ม `Listing` (`/L`) สำหรับจำลองผลก่อนรันจริง
- **Built-in Admin Notepad & Bilingual UI (TH / EN):** เปิด Notepad สิทธิ์แอดมินได้ทันที และสลับภาษาไทย/อังกฤษได้บนหน้าจอ
- **Side-by-Side Log Console:** แสดงหน้าต่าง Console คู่ขนานกับหน้าต่าง GUI เพื่อติดตามสถานะการสแกนและคำสั่งที่รัน

---

## 🚀 วิธีใช้งาน (Usage)

1. เปิด **PowerShell** หรือ **Windows Terminal** ด้วยสิทธิ์ **Run as Administrator**
2. คัดลอกคำสั่งด้านล่างไปวางแล้วกด **Enter**

### แบบลิงก์ย่อ (แนะนำ)
```powershell
iex (irm bit.ly/Robocopy)
```

### แบบลิงก์ตรงจาก GitHub
```powershell
iex (irm [https://raw.githubusercontent.com/itgroceries-sudo/RobocopyRescue/main/RobocopyRescue.ps1](https://raw.githubusercontent.com/itgroceries-sudo/RobocopyRescue/main/RobocopyRescue.ps1))
```

3. เลือกใช้งานตามแท็บที่ต้องการ:
   - **Tab 1 (User Profile Rescue):**
     - เลือก User เก่าจากช่อง **Auto-Scan** (หรือกดปุ่ม `Browse / เลือก`)
     - ตรวจสอบโฟลเดอร์ปลายทาง `BAK-DD-MM-YY`
     - ติ๊กโฟลเดอร์ที่ต้องการ แล้วกด **Start Copy / เริ่มก๊อปปี้** หรือกด **Save As .cmd / บันทึกเป็น .cmd** เพื่อเก็บไว้ใช้แบบดับเบิลคลิก หรือกด **Admin Notepad / เปิด Notepad แอดมิน** เพื่อเลือกไฟล์เองผ่าน `Ctrl + O`
   - **Tab 2 (FastCopy Mode):**
     - ระบุ `Source` และ `DestDir` เลือก `Mode` และตั้งค่า Filter / Options ตามต้องการ
     - กด **Listing** เพื่อดูรายการไฟล์ที่จะทำงาน หรือกด **Execute** เพื่อเริ่มทำงาน (สามารถกด **Stop** เพื่อหยุดกลางคันได้)

<details>
  <summary>Click to View UI</summary>
  <p align="center">
    <img width="48%" alt="UI Main Options" src="https://github.com/user-attachments/assets/826776e1-f801-4bbd-bdbf-a813719fae52" />
    <img width="48%" alt="UI Classic Apps" src="https://github.com/user-attachments/assets/77f85894-51b5-4038-a9d5-df4e3af48555" />
  </p>
</details>

---

## ⚠️ หมายเหตุ (Notes)

- จำเป็นต้องรันด้วยสิทธิ์ **Administrator** เพื่อให้พารามิเตอร์ `/ZB` ของ Robocopy และ Admin Notepad สามารถทะลุสิทธิ์ Permission ของ Windows เก่าได้
- เครื่องที่รันคำสั่ง `iex (irm ...)` จำเป็นต้องเชื่อมต่ออินเทอร์เน็ตเพื่อดึงสคริปต์จาก GitHub (หากต้องการใช้งานออฟไลน์ ให้ใช้ปุ่ม **Save As .cmd** เก็บไฟล์ไว้ล่วงหน้า)
- โหมด `Sync (Size/Date)` (`/MIR`) และ `Delete All` มีผลต่อการลบไฟล์ ควรตรวจสอบปลายทาง/ต้นทางให้รอบคอบก่อนกดยืนยัน

---

## 👨‍💻 เครดิตและช่องทางติดตาม (Credits & Contact)

พัฒนาและดูแลโดย **IT Groceries Shop**

- **GitHub:** [itgroceries-sudo/RobocopyRescue](https://github.com/itgroceries-sudo/RobocopyRescue)
- **Facebook:** [Adm1n1straTOE](https://www.facebook.com/Adm1n1straTOE/)
- **YouTube:** [@itgroceries](https://www.youtube.com/@itgroceries)

---

## 📄 License

โปรเจกต์นี้เผยแพร่ภายใต้สัญญาอนุญาต [MIT License](LICENSE) — สามารถนำไปใช้งาน ดัดแปลง หรือแจกจ่ายต่อได้โดยอิสระ
