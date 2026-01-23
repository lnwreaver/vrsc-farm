# VRSC FARM (Termux / Android)

ฟาร์มขุด **VerusCoin (VRSC)** บน Android (Termux)  
ออกแบบสำหรับใช้งานจริง, โคลนได้ทั้งฟาร์ม, แก้ config ที่เดียว

---

## โครงสร้างโฟลเดอร์
vrsc/ ├─ bin/ │  
└─ ccminer 
├─ conf/ 
│  └─ web.conf        
# แก้ Wallet / Pool / Threads 
├─ logs/ 
│  └─ miner.log      
# log runtime (ไม่ push ขึ้น Git) 
├─ run-miner.sh       
# สคริปต์รันขุด 
└─ README.md
---

## วิธีใช้งาน (เครื่องใหม่ / เครื่องลูก)

### 1) Clone โปรเจกต์
```bash
git clone https://github.com/lnwreaver/vrsc-farm.git
cd vrsc-farm
---

## License
Private use / Educational purpose  
Not financial advice
