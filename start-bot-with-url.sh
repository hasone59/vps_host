#!/bin/bash


echo "🚀 بدء تشغيل بوت الواتساب مع Cloudflare Tunnel..."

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
sleep 10

# استخراج الرابط من الـ log
URL=$(grep "trycloudflare.com" tunnel-output.log | head -1 | sed 's/.*https:\/\/\([^ ]*\).*/https:\/\1/')

if [ ! -z "$URL" ]; then
    echo "" > current-url.txt
    echo "🔗 الرابط الجديد: $URL" >> current-url.txt
    echo "📱 لوحة الإدارة: $URL/dashboard" >> current-url.txt
    echo "✅ تم حفظ الرابط في ملف current-url.txt"
    echo ""
    echo "🔗 الرابط الجديد: $URL"
    echo "📱 لوحة الإدارة: $URL/dashboard"
    echo ""
    echo "💡 الرابط محفوظ في ملف current-url.txt"
else
    echo "❌ لم يتم العثور على الرابط"
fi

# انتظار حتى يتم إيقاف العملية
wait $TUNNEL_PID

# إيقاف الخادم عند إيقاف النفق
kill $SERVER_PID 