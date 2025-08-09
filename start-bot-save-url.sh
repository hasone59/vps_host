#!/bin/bash

echo "🚀 بدء تشغيل بوت الواتساب..."

# إيقاف أي process يستخدم المنفذ 3000
echo "📋 إيقاف العمليات السابقة..."
lsof -ti:3000 | xargs kill -9 2>/dev/null || true

# تشغيل الخادم في الخلفية
echo "🔧 تشغيل الخادم..."
node server/server.js &
SERVER_PID=$!

# انتظار قليل لبدء الخادم
sleep 3

# تشغيل Cloudflare Tunnel وحفظ الرابط
echo "🌐 تشغيل Cloudflare Tunnel..."
echo "📱 انتظر حتى يظهر الرابط الجديد..."

# تشغيل cloudflared وحفظ الـ output
cloudflared tunnel --url http://localhost:3000 2>&1 | tee tunnel-output.log &
TUNNEL_PID=$!

# انتظار قليل لظهور الرابط
sleep 15

# استخراج الرابط من الـ log بشكل صحيح
URL=$(grep "trycloudflare.com" tunnel-output.log | grep -o "https://[^ ]*" | head -1)

if [ ! -z "$URL" ]; then
    # حفظ الرابط في ملف
    echo "🔗 الرابط الجديد: $URL" > current-url.txt
    echo "📱 لوحة الإدارة: $URL/dashboard" >> current-url.txt
    echo "⏰ تم الحفظ في: $(date)" >> current-url.txt
    
    echo ""
    echo "✅ تم حفظ الرابط في ملف current-url.txt"
    echo "🔗 الرابط الجديد: $URL"
    echo "📱 لوحة الإدارة: $URL/dashboard"
    echo ""
    echo "💡 لمعرفة الرابط: cat current-url.txt"
else
    echo "❌ لم يتم العثور على الرابط"
    echo "🔍 جاري البحث في الـ log..."
    cat tunnel-output.log | grep "trycloudflare.com"
fi

# انتظار حتى يتم إيقاف العملية
wait $TUNNEL_PID

# إيقاف الخادم عند إيقاف النفق
kill $SERVER_PID 