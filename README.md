# DRS ERP — Windows

**العربية** · [English](#english)

## التنزيل والتثبيت

1. افتح صفحة **Releases** في هذا المستودع واختر أحدث إصدار.
2. نزّل أحد الملفين:
   - `DRS-ERP-Setup-<الإصدار>-win-x64.exe` — **المثبّت** (موصى به).
   - `DRS-ERP-<الإصدار>-win-x64-portable.zip` — **نسخة محمولة** بلا تثبيت.
3. للمثبّت: شغّل الملف، اختر اللغة (العربية أو الإنجليزية)، ثم اتبع الخطوات. يُثبَّت البرنامج للمستخدم الحالي دون صلاحيات المدير، مع اختصار في قائمة ابدأ واختصار اختياري على سطح المكتب.
4. للنسخة المحمولة: فك الضغط في أي مجلد وشغّل `drs_erp_client.exe`.
5. سجّل الدخول بحسابك. عنوان الخادم مضبوط مسبقاً.

**المتطلبات:** ويندوز 10 أو 11 (64 بت) واتصال بالإنترنت.

**إن ظهر تحذير SmartScreen** («ويندوز حمى جهازك»): اضغط «مزيد من المعلومات» ثم «التشغيل على أي حال». الملفات غير موقّعة رقمياً حالياً.

**التحقق من الملف (اختياري):** قارن بصمة الملف بما في `SHA256SUMS` من الإصدار نفسه:

```powershell
Get-FileHash .\DRS-ERP-Setup-<الإصدار>-win-x64.exe -Algorithm SHA256
```

**إلغاء التثبيت:** من «الإعدادات ← التطبيقات» أو من اختصار «إلغاء تثبيت DRS ERP» في قائمة ابدأ.

**الترقية:** ثبّت الإصدار الأحدث فوق الحالي؛ تبقى بياناتك.

---

<a id="english"></a>

## Download and install

1. Open this repository's **Releases** page and pick the latest release.
2. Download one of:
   - `DRS-ERP-Setup-<version>-win-x64.exe` — the **installer** (recommended).
   - `DRS-ERP-<version>-win-x64-portable.zip` — a **portable** copy, no installation.
3. Installer: run it, choose the language (Arabic or English) and follow the steps. It installs for the current user without administrator rights, with a Start-menu shortcut and an optional desktop shortcut.
4. Portable: unzip anywhere and run `drs_erp_client.exe`.
5. Sign in with your account. The server address is preset.

**Requirements:** Windows 10 or 11 (64-bit) and an internet connection.

**If SmartScreen warns** ("Windows protected your PC"): click "More info", then "Run anyway". The files are not code-signed yet.

**Verify the download (optional):** compare the file's hash with `SHA256SUMS` from the same release:

```powershell
Get-FileHash .\DRS-ERP-Setup-<version>-win-x64.exe -Algorithm SHA256
```

**Uninstall:** Settings → Apps, or the "Uninstall DRS ERP" Start-menu shortcut.

**Upgrade:** install the newer version over the current one; your data stays.

---

Copyright © 2026 ORVALIQ. All rights reserved. Proprietary software — binaries are provided for installation only. See [LICENSE](LICENSE).
