TWRP Recovery для Realme C61 (RMX3930 / RE6054) — Android 16

Неофициальная сборка Team Win Recovery Project (TWRP) для Realme C61 (RMX3930 / RE6054, Unisoc T612 / ums9230_latte) с поддержкой расшифровки раздела данных на прошивках Android 16 и рабочим режимом fastbootd.

Основные возможности:
- Устройство: Realme C61 (RMX3930 / RE6054, ums9230_latte, Virtual A/B, vendor_boot v4)
- Поддержка шифрования: Расшифровка /data (FBE v2 + Metadata Encryption) по PIN-коду, паролю или графическому ключу на базе криптографического стека Android 16.
- Режим fastbootd: Рабочий режим fastbootd для прошивки динамических и физических разделов с ПК.
- Резервное копирование и прошивка образов: Поддержка бэкапа и восстановления основных системных разделов, калибровок сети/IMEI (ProdNV, NV), а также работа с MicroSD и USB-OTG.
- Интерфейс и периферия:
  - Сенсорный экран с компенсацией верхнего выреза камеры.
  - Стабильный ADB и ручное включение MTP (Монтирование -> Включить/Выключить MTP).
  - Виброотклик, регулировка яркости экрана, отображение температуры ЦП и заряда батареи.
  - Русский язык интерфейса по умолчанию.

Инструкция по установке:

Важно: Перед установкой убедитесь, что загрузчик (Bootloader) разблокирован, и заранее сохраните резервную копию стоковых разделов vendor_boot и vbmeta.

1. Переведите смартфон в режим Bootloader (adb reboot bootloader или кнопками при подключении кабеля).
2. Прошейте vbmeta с отключением dm-verity:
   fastboot --disable-verity flash vbmeta_a vbmeta.img
   fastboot --disable-verity flash vbmeta_b vbmeta.img
   (Если используется уже готовый пропатченный образ vbmeta.img с флагом 1, достаточно: fastboot flash vbmeta_a vbmeta.img и fastboot flash vbmeta_b vbmeta.img.)
3. Прошейте образ vendor_boot.img в нужный слот (или в оба слота):
   fastboot flash vendor_boot_a vendor_boot.img
   fastboot flash vendor_boot_b vendor_boot.img
   (Либо в текущий активный слот: fastboot flash vendor_boot vendor_boot.img.)
4. Перезагрузитесь в Recovery:
   fastboot reboot recovery

Примечания:
- Подключение MTP: По умолчанию после разблокировки экрана активен ADB. Для доступа к памяти с ПК нажмите Включить MTP в меню Монтирование.
- Предупреждение: Не очищайте разделы ProdNV и NV-калибровки без резервной копии.
