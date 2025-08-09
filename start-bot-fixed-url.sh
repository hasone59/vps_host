#!/bin/bash

echo "🚀 بدء تشغيل بوت الواتساب مع رابط ثابت..."

# إيقاف أي process يستخدم المنفذ 3000
echo "📋 إيقاف العمليات السابقة..."
lsof -ti:3000 | xargs kill -9 2>/dev/null || true

# تشغيل الخادم في الخلفية
echo "🔧 تشغيل الخادم..."
node server/server.js &
SERVER_PID=$!

# انتظار قليل لبدء الخادم
sleep 3

# تشغيل النفق المسمى
echo "🌐 تشغيل النفق المسمى..."
echo "📱 الرابط الثابت: https://mehan11.duckdns.org"
echo "📱 لوحة الإدارة: https://mehan11.duckdns.org/dashboard"

# حفظ الرابط في ملف
echo "https://mehan11.duckdns.org" > fixed-url.txt
echo "لوحة الإدارة: https://mehan11.duckdns.org/dashboard" >> fixed-url.txt

cloudflared tunnel run --url http://localhost:3000 my-whatsapp-bot

# عند إيقاف النفق، إيقاف الخادم أيضاً
kill $SERVER_PID 