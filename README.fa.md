<div dir="rtl">

<div align="center">
  <img src="docs/banner.svg" alt="فاز اول پردازش تصویر روی FPGA (پیش‌نمونه MATLAB)" width="100%" />
  <br/><br/>
  <a href="#فهرست-کامل-فایل‌ها"><img alt="Files" src="https://img.shields.io/badge/Files-6-34d399?style=for-the-badge" /></a>
  <a href="#مرجع-ماژول‌های-rtl"><img alt="HDL" src="https://img.shields.io/badge/HDL-0-a78bfa?style=for-the-badge" /></a>
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/License-MIT-6366f1?style=for-the-badge" /></a>
  <p><strong>فارسی</strong> | <a href="README.md">English Documentation (مستندات کامل)</a></p>

</div>

---

## معرفی جامع پروژه

اسکریپت‌های پیش‌نمونه‌سازی MATLAB (`matlabImg.m` و `mat.m`) و تصویر تست نویز نمک‌وفلفل جهت ارزیابی پیش از پیاده‌سازی سخت‌افزاری.

تمام جداول ماژول‌ها، پورت‌ها، پارامترها، قیدهای `.xdc`، آمار فایل‌های `.coe/.mem` و هش‌های SHA-256 **مستقیماً از سورس واقعی داخل مخزن استخراج شده‌اند**.

---

## آمار و ساختار مخزن

| شاخص | مقدار |
| --- | :---: |
| **کل فایل‌های تمیز** | `6` |
| **فایل‌های Verilog / SystemVerilog** | `0` |
| **فایل‌های VHDL** | `0` |
| **فایل‌های قید XDC** | `0` |
| **فایل‌های حافظه/ضریب (`.coe/.mem`)** | `0` |
| **اسکریپت‌های Python / TCL / MATLAB** | `2` |
| **گزارش‌های PDF** | `0` |
| **مجموع خطوط کد (HDL + اسکریپت)** | `117` |
| **حجم کل مخزن** | `41.8 KB` |

## تصاویر و خروجی‌های واقعی

| فایل | پیش‌نمایش |
| --- | :---: |
| `noisy_salt_pepper.png` | ![noisy_salt_pepper](noisy_salt_pepper.png) |

---

## مرجع ماژول‌های RTL

---

## فهرست کامل فایل‌ها

| # | مسیر فایل | نوع | حجم | SHA-256 |
| :---: | --- | :---: | :---: | :---: |
| 1 | [`.gitignore`](.gitignore) | `—` | `0.5 KB` | `bad346e4` |
| 2 | [`docs/banner.svg`](docs/banner.svg) | `.svg` | `2.1 KB` | `507551b9` |
| 3 | [`LICENSE`](LICENSE) | `—` | `1.1 KB` | `866df8cf` |
| 4 | [`mat.m`](mat.m) | `.m` | `1.0 KB` | `80763692` |
| 5 | [`matlabImg.m`](matlabImg.m) | `.m` | `1.8 KB` | `548c33a0` |
| 6 | [`noisy_salt_pepper.png`](noisy_salt_pepper.png) | `.png` | `35.4 KB` | `837e184a` |

---

## راهنمای اجرا و عیب‌یابی

- فایل‌های RTL و تست‌بنچ‌ها را در یک پروژه Vivado هدف قرار داده و `Behavioral Simulation` یا `Synthesis → Implementation → Bitstream` را اجرا کنید.
- هشدار `ZPS7-1` در طراحی‌های تمام-PL روی Zynq-7000 طبیعی است و مانع پروگرم کردن از طریق JTAG نیست.
- تمام پوشه‌های بیلد سنگین Vivado و `ipshared/` توسط `.gitignore` حذف شده‌اند.

---

<div align="center"><strong>محمدصادق قاسمی</strong> — دانشگاه صنعتی اصفهان | گیت‌هاب: <a href="https://github.com/mohammas3983">@mohammas3983</a> | لایسنس MIT</div>
</div>