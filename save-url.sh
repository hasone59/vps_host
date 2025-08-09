#!/bin/bash

# تشغيل البوت وحفظ الرابط
./start-bot.sh 2>&1 | tee bot-output.log

# استخراج الرابط من الـ log
URL=$(grep "trycloudflare.com" bot-output.log | head -1 | sed 's/.*https:\/\/\([^ ]*\).*/https:\/\1/')

if [ ! -z "$URL" ]; then
    echo "🔗 الرابط الجديد: $URL" > current-url.txt
    echo "✅ تم حفظ الرابط في ملف current-url.txt"
    echo "📱 يمكنك الوصول للبوت عبر: $URL"
else
    echo "❌ لم يتم العثور على الرابط"
fi 