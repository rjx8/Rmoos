# Rmoos

تطبيق تيليجرام مصغّر (صفحة ثابتة) لجدول المذاكرة: 35 يوم، جدولين (مقاطع التأسيس وكتاب التجميعات)، ملفات للتحميل، وحفظ التقدم تلقائيًا.

## الملفات

- `index.html`: الصفحة كلها (البيانات في `DAYS`، والملفات في `FILES`).
- `tailwind.css`: ستايل Tailwind مبني مسبقًا (بدل الـ CDN، أسرع ويشتغل بدون اعتماد خارجي). `tailwind.config.js` إعداده.
- `files/`: ملفات الـ PDF (`foundation.pdf`، `collections.pdf`، `laws.pdf`). لو غيّرت اسم ملف عدّل `FILES` في `index.html`.
- `Cat4.png`: صورة الاحتفال عند الإنجاز.

## تعديل الجدول

عدّل مصفوفة `DAYS` في `index.html`. لو أضفت كلاسات Tailwind جديدة أعد البناء:

```
npm i -D tailwindcss@3.4.17
echo '@tailwind base;@tailwind components;@tailwind utilities;' > /tmp/in.css
npx tailwindcss -c tailwind.config.js -i /tmp/in.css -o tailwind.css --minify
```

## الحفظ

التقدم يتحفظ بالمتصفح (`localStorage`) مع نسخ احتياطية تلقائية، ويتزامن مع حساب تيليجرام (CloudStorage) داخل التطبيق. من «النسخ والاسترجاع»: رمز `RM4-…` أو ملف JSON.
