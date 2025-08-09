#!/bin/bash

echo "🚀 بدء إعداد السيرفر..."

# تحديث النظام
echo "📦 تحديث النظام..."
sudo apt update && sudo apt upgrade -y
sudo apt install curl wget git unzip nginx -y

# تثبيت Node.js
echo "📦 تثبيت Node.js..."
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -
sudo apt install -y nodejs

# تثبيت PM2
echo "🔧 تثبيت PM2..."
sudo npm install -g pm2

# إنشاء مجلد المشروع
echo "📁 إنشاء مجلد المشروع..."
sudo mkdir -p /var/www/whatsapp-bot
sudo chown $USER:$USER /var/www/whatsapp-bot

# إعداد Firewall
echo "🔒 إعداد Firewall..."
sudo ufw allow ssh
sudo ufw allow 80
sudo ufw allow 443
sudo ufw --force enable

echo ""
echo "✅ تم إعداد السيرفر بنجاح!"
echo ""
echo "📋 الخطوات التالية:"
echo "1. ارفع ملفات المشروع إلى /var/www/whatsapp-bot"
echo "2. شغل: cd /var/www/whatsapp-bot && npm install"
echo "3. أضف دومينك في إعدادات Nginx"
echo "4. شغل: pm2 start server/server.js --name whatsapp-bot"
echo ""
echo "🔗 روابط مفيدة:"
echo "- PM2: pm2 monit"
echo "- Logs: pm2 logs whatsapp-bot"
echo "- Status: pm2 status" 