 TWRP Recovery — Realme C61 (`ums9230_latte`)

![TWRP](https://img.shields.io/badge/TWRP-3.7.1__14-blue?style=for-the-badge) ![Android](https://img.shields.io/badge/Android-16-brightgreen?style=for-the-badge) ![Platform](https://img.shields.io/badge/SoC-ums9230__latte-orange?style=for-the-badge)

Неофициальная сборка Team Win Recovery Project для устройств на платформе Unisoc T612 (`ums9230_latte`) с полноценной расшифровкой Android 16 и поддержкой `fastbootd`.

---

 Основные возможности

- Расшифровка данных: полная поддержка FBEv2 и Metadata Encryption на прошивках Android 16
- Резервное копирование: бэкап и восстановление `Data`, системных разделов и калибровок (`ProdNV`, `CaliNV`, `FixNV`, `RuntimeNV`).
- Инструменты и периферия: рабочий `fastbootd`, ручной MTP (Монтирование -> Включить MTP), виброотклик, регулировка подсветки, MicroSD и USB-OTG.

---

 Установка

> Важно: предварительно разблокируйте загрузчик и сохраните резервную копию стоковых `vendor_boot.img` и `vbmeta.img`.

```bash
adb reboot bootloader
fastboot --disable-verity --disable-verification flash vbmeta_a vbmeta.img
fastboot --disable-verity --disable-verification flash vbmeta_b vbmeta.img
fastboot flash vendor_boot_a vendor_boot.img
fastboot flash vendor_boot_b vendor_boot.img
fastboot reboot recovery
```

 Примечания

- Режим MTP: после ввода пароля активен ADB; для передачи файлов нажмите Включить MTP в меню Монтирование.
- Калибровки сети: не очищайте разделы `ProdNV` и NV без резервной копии.
