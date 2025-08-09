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

# تشغيل Cloudflare Tunnel
echo "🌐 تشغيل Cloudflare Tunnel..."
echo "📱 انتظر حتى يظهر الرابط الجديد..."

# تشغيل cloudflared
cloudflared tunnel --url http://localhost:3000

# عند إيقاف النفق، إيقاف الخادم أيضاً
kill $SERVER_PID 