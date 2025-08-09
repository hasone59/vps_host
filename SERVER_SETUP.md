# دليل إعداد السيرفر الحقيقي - بوت الواتساب

## 📋 المتطلبات الأساسية
- سيرفر Ubuntu 20.04 أو أحدث
- دومين (مثل: mybot.com)
- SSH access للسيرفر

---

## 🚀 الخطوة الأولى: تحديث النظام

```bash
# تحديث النظام
sudo apt update && sudo apt upgrade -y

# تثبيت الحزم الأساسية
sudo apt install curl wget git unzip -y
```

---

## 📦 الخطوة الثانية: تثبيت Node.js

```bash
# إضافة NodeSource repository
curl -fsSL https://deb.nodesource.com/setup_20.x | sudo -E bash -

# تثبيت Node.js
sudo apt install -y nodejs

# التحقق من التثبيت
node --version
npm --version
```

---

## 🗄️ الخطوة الثالثة: تثبيت قاعدة البيانات (اختياري)

```bash
# تثبيت MySQL
sudo apt install mysql-server -y

# تشغيل MySQL
sudo systemctl start mysql
sudo systemctl enable mysql

# إعداد كلمة مرور MySQL
sudo mysql_secure_installation
```

---

## 🔧 الخطوة الرابعة: تثبيت PM2 (إدارة العمليات)

```bash
# تثبيت PM2 عالمياً
sudo npm install -g pm2

# حفظ إعدادات PM2
pm2 save
pm2 startup
```

---

## 📁 الخطوة الخامسة: رفع المشروع

```bash
# إنشاء مجلد للمشروع
mkdir -p /var/www/whatsapp-bot
cd /var/www/whatsapp-bot

# رفع الملفات (استخدم scp أو git)
# مثال: scp -r ./* user@server:/var/www/whatsapp-bot/

# تثبيت dependencies
npm install
```

---

## 🔐 الخطوة السادسة: إعداد متغيرات البيئة

```bash
# إنشاء ملف .env
nano .env

# إضافة المتغيرات المطلوبة
NODE_ENV=production
PORT=3000
# أضف باقي المتغيرات حسب مشروعك
```

---

## 🌐 الخطوة السابعة: إعداد Nginx (Reverse Proxy)

```bash
# تثبيت Nginx
sudo apt install nginx -y

# إنشاء ملف إعدادات الموقع
sudo nano /etc/nginx/sites-available/whatsapp-bot
```

### محتوى ملف Nginx:
```nginx
server {
    listen 80;
    server_name your-domain.com;  # استبدل بدومينك

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
        proxy_cache_bypass $http_upgrade;
    }
}
```

```bash
# تفعيل الموقع
sudo ln -s /etc/nginx/sites-available/whatsapp-bot /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl reload nginx
```

---

## 🔒 الخطوة الثامنة: إعداد SSL (Let's Encrypt)

```bash
# تثبيت Certbot
sudo apt install certbot python3-certbot-nginx -y

# الحصول على شهادة SSL
sudo certbot --nginx -d your-domain.com

# تجديد تلقائي للشهادة
sudo crontab -e
# أضف هذا السطر: 0 12 * * * /usr/bin/certbot renew --quiet
```

---

## 🚀 الخطوة التاسعة: تشغيل البوت

```bash
# تشغيل البوت مع PM2
cd /var/www/whatsapp-bot
pm2 start server/server.js --name "whatsapp-bot"

# حفظ إعدادات PM2
pm2 save

# التحقق من حالة البوت
pm2 status
pm2 logs whatsapp-bot
```

---

## 🔧 الخطوة العاشرة: إعداد Firewall

```bash
# تثبيت UFW
sudo apt install ufw -y

# إعداد Firewall
sudo ufw allow ssh
sudo ufw allow 80
sudo ufw allow 443
sudo ufw enable
```

---

## 📊 الخطوة الحادية عشر: مراقبة الأداء

```bash
# تثبيت أدوات المراقبة
sudo apt install htop -y

# مراقبة الموارد
htop
pm2 monit
```

---

## 🔄 الخطوة الثانية عشر: إعداد النسخ الاحتياطي

```bash
# إنشاء script للنسخ الاحتياطي
nano backup.sh
```

### محتوى script النسخ الاحتياطي:
```bash
#!/bin/bash
BACKUP_DIR="/backup/$(date +%Y%m%d)"
mkdir -p $BACKUP_DIR

# نسخ المشروع
cp -r /var/www/whatsapp-bot $BACKUP_DIR/

# نسخ قاعدة البيانات (إذا كانت موجودة)
mysqldump -u root -p database_name > $BACKUP_DIR/database.sql

echo "تم النسخ الاحتياطي في: $BACKUP_DIR"
```

```bash
# جعل الـ script قابل للتنفيذ
chmod +x backup.sh

# إضافة للـ cron (نسخ احتياطي يومي)
crontab -e
# أضف: 0 2 * * * /path/to/backup.sh
```

---

## 🛠️ أوامر مفيدة للصيانة

```bash
# إعادة تشغيل البوت
pm2 restart whatsapp-bot

# عرض logs البوت
pm2 logs whatsapp-bot

# تحديث المشروع
cd /var/www/whatsapp-bot
git pull
npm install
pm2 restart whatsapp-bot

# مراقبة الموارد
htop
df -h
free -h

# فحص حالة الخدمات
sudo systemctl status nginx
sudo systemctl status mysql
pm2 status
```

---

## 📞 معلومات الاتصال

- **رابط البوت:** https://your-domain.com
- **لوحة الإدارة:** https://your-domain.com/dashboard
- **SSH:** ssh user@your-server-ip
- **PM2:** pm2 monit

---

## ⚠️ ملاحظات مهمة

1. **استبدل `your-domain.com` بدومينك الحقيقي**
2. **غير كلمات المرور الافتراضية**
3. **أضف متغيرات البيئة المطلوبة**
4. **اختبر البوت قبل الإنتاج**
5. **احتفظ بنسخ احتياطية منتظمة**

---

## 🆘 استكشاف الأخطاء

```bash
# فحص logs البوت
pm2 logs whatsapp-bot --lines 100

# فحص logs Nginx
sudo tail -f /var/log/nginx/error.log

# فحص حالة الخدمات
sudo systemctl status nginx
sudo systemctl status mysql
pm2 status

# فحص المنافذ المفتوحة
sudo netstat -tulpn
``` 