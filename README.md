# ORVALIQ «أورفاليك» — Windows & Android

*Smart Accounting. Unified. — محاسبة ذكية. موحّدة.*

**العربية** · [English](#english)

## التنزيل والتثبيت

1. افتح صفحة **Releases** في هذا المستودع واختر أحدث إصدار.
2. نزّل أحد الملفين:
   - `ORVALIQ-Setup-<الإصدار>-win-x64.exe` — **المثبّت** (موصى به).
   - `ORVALIQ-<الإصدار>-win-x64-portable.zip` — **نسخة محمولة** بلا تثبيت.
3. للمثبّت: شغّل الملف، اختر اللغة (العربية أو الإنجليزية)، ثم اتبع الخطوات. يُثبَّت البرنامج للمستخدم الحالي دون صلاحيات المدير، مع اختصار في قائمة ابدأ واختصار اختياري على سطح المكتب.
4. للنسخة المحمولة: فك الضغط في أي مجلد وشغّل `drs_erp_client.exe`.
5. سجّل الدخول بحسابك. عنوان الخادم مضبوط مسبقاً.

**المتطلبات:** ويندوز 10 أو 11 (64 بت) واتصال بالإنترنت.

**إن ظهر تحذير SmartScreen** («ويندوز حمى جهازك»): اضغط «مزيد من المعلومات» ثم «التشغيل على أي حال». الملفات غير موقّعة رقمياً حالياً.

**التحقق من الملف (اختياري):** قارن بصمة الملف بما في `SHA256SUMS` من الإصدار نفسه:

```powershell
Get-FileHash .\ORVALIQ-Setup-<الإصدار>-win-x64.exe -Algorithm SHA256
```

**إلغاء التثبيت:** من «الإعدادات ← التطبيقات» أو من اختصار «إلغاء تثبيت ORVALIQ» في قائمة ابدأ.

**الترقية:** ثبّت الإصدار الأحدث فوق الحالي؛ تبقى بياناتك.

## أندرويد

نزّل من الإصدار الذي يحمل اللاحقة `-android`:
- `ORVALIQ-<الإصدار>-android-arm64-v8a.apk` — لمعظم الهواتف (اختره إن لم تكن متأكداً).
- `ORVALIQ-<الإصدار>-android-armeabi-v7a.apk` — للأجهزة القديمة 32 بت.
- `ORVALIQ-<الإصدار>-android-x86_64.apk` — لأجهزة x86_64 والمحاكيات.
- `ORVALIQ-<الإصدار>-android-universal.apk` — ملف واحد لكل الأجهزة (أكبر حجماً).
- `ORVALIQ-<الإصدار>-android.aab` — حزمة الرفع إلى Google Play.

افتح ملف APK على الهاتف واسمح بالتثبيت من هذا المصدر عند السؤال. يتطلب أندرويد 8.0 فما فوق. كل الملفات موقّعة بمفتاح إصدار ORVALIQ، فتُثبَّت الإصدارات اللاحقة فوق السابقة مع بقاء البيانات. ملاحظة: ماسح الباركود يستخدم Google ML Kit على أندرويد (مكتبة من Google بشروطها، ليست مفتوحة المصدر).

---

<a id="english"></a>

## Download and install

1. Open this repository's **Releases** page and pick the latest release.
2. Download one of:
   - `ORVALIQ-Setup-<version>-win-x64.exe` — the **installer** (recommended).
   - `ORVALIQ-<version>-win-x64-portable.zip` — a **portable** copy, no installation.
3. Installer: run it, choose the language (Arabic or English) and follow the steps. It installs for the current user without administrator rights, with a Start-menu shortcut and an optional desktop shortcut.
4. Portable: unzip anywhere and run `drs_erp_client.exe`.
5. Sign in with your account. The server address is preset.

**Requirements:** Windows 10 or 11 (64-bit) and an internet connection.

**If SmartScreen warns** ("Windows protected your PC"): click "More info", then "Run anyway". The files are not code-signed yet.

**Verify the download (optional):** compare the file's hash with `SHA256SUMS` from the same release:

```powershell
Get-FileHash .\ORVALIQ-Setup-<version>-win-x64.exe -Algorithm SHA256
```

**Uninstall:** Settings → Apps, or the "Uninstall ORVALIQ" Start-menu shortcut.

**Upgrade:** install the newer version over the current one; your data stays.

## Android

Download from the release whose tag ends in `-android`:
- `ORVALIQ-<version>-android-arm64-v8a.apk` — most phones (pick this one if unsure).
- `ORVALIQ-<version>-android-armeabi-v7a.apk` — older 32-bit devices.
- `ORVALIQ-<version>-android-x86_64.apk` — x86_64 devices and emulators.
- `ORVALIQ-<version>-android-universal.apk` — one file for every device (larger).
- `ORVALIQ-<version>-android.aab` — bundle for Google Play upload.

Open the APK on the phone and allow installs from that source when asked. Requires Android 8.0+. Every file is signed with the ORVALIQ release key, so later versions install over earlier ones and keep your data. Note: the barcode scanner uses Google ML Kit on Android (Google's library under Google's terms, not open source).

---

Copyright © 2026 ORVALIQ. All rights reserved. Proprietary software — binaries are provided for installation only. See [LICENSE](LICENSE).
