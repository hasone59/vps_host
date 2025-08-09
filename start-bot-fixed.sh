#!/bin/bash

echo "🚀 بدء تشغيل بوت الواتساب مع دومين ثابت..."

# إيقاف أي process يستخدم المنفذ 3000
echo "📋 إيقاف العمليات السابقة..."
lsof -ti:3000 | xargs kill -9 2>/dev/null || true

# تحديث Duck DNS
echo "🌐 تحديث Duck DNS..."
curl "https://www.duckdns.org/update?domains=mehan11&token=121c1e7e-2f64-472b-bba3-57ef509fb2f0&ip=$(curl -s ifconfig.me)"

# تشغيل الخادم
echo "🔧 تشغيل الخادم..."
node server/server.js

echo ""
echo "✅ البوت يعمل الآن!"
echo "🌐 الرابط الثابت: http://mehan11.duckdns.org:3000"
echo "📱 لوحة الإدارة: http://mehan11.duckdns.org:3000/dashboard"
echo ""
echo "💡 ملاحظة: تأكد من فتح المنفذ 3000 في الراوتر إذا كنت تريد الوصول من خارج الشبكة المحلية" 