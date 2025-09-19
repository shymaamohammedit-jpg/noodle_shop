
# نستخدم صورة Dart الرسمية
FROM dart:stable

# نحدد مجلد العمل داخل الحاوية
WORKDIR /app

# ننسخ الملفات من جهازك إلى داخل الحاوية
COPY . .

# نشغل التطبيق (ملفك اسمه noodle_shop.dart)
CMD ["dart", "run", "noodle_shop.dart"]