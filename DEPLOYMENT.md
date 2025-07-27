# 🚀 دليل النشر على السيرفر

## 📋 نظرة عامة

هذا الدليل سيساعدك في نشر بوت WhatsApp للوظائف على مختلف منصات الاستضافة السحابية.

## 🌐 خيارات النشر الموصى بها

### 1. Render (مجاني - الأفضل للمبتدئين)

#### المميزات:
- ✅ مجاني
- ✅ سهل الإعداد
- ✅ دعم Node.js
- ✅ SSL تلقائي
- ✅ قاعدة بيانات SQLite

#### خطوات النشر:

1. **إنشاء حساب على Render**
   - اذهب إلى [render.com](https://render.com)
   - سجل حساب جديد

2. **ربط المشروع**
   ```bash
   # ارفع المشروع على GitHub أولاً
   git add .
   git commit -m "Initial commit"
   git push origin main
   ```

3. **إعداد الخدمة على Render**
   - اذهب لـ "New Web Service"
   - اربط مستودع GitHub
   - اختر الفرع `main`

4. **إعداد متغيرات البيئة**
   ```
   NODE_ENV=production
   PORT=3000
   ```

5. **إعداد أوامر البناء والتشغيل**
   - **Build Command:** `npm install`
   - **Start Command:** `npm start`

### 2. Railway (مجاني - سريع)

#### المميزات:
- ✅ مجاني
- ✅ سريع النشر
- ✅ دعم تلقائي لـ Node.js
- ✅ قاعدة بيانات مدمجة

#### خطوات النشر:

1. **إنشاء حساب على Railway**
   - اذهب إلى [railway.app](https://railway.app)
   - سجل حساب جديد

2. **ربط المشروع**
   - اربط مستودع GitHub
   - Railway سيكتشف تلقائياً أنه مشروع Node.js

3. **إعداد متغيرات البيئة**
   ```
   NODE_ENV=production
   PORT=3000
   ```

### 3. Heroku (مدفوع - احترافي)

#### المميزات:
- ✅ موثوقية عالية
- ✅ أداء ممتاز
- ✅ دعم 24/7
- ✅ أدوات متقدمة

#### خطوات النشر:

1. **إنشاء حساب على Heroku**
   - اذهب إلى [heroku.com](https://heroku.com)
   - سجل حساب جديد

2. **تثبيت Heroku CLI**
   ```bash
   # Windows
   winget install --id=Heroku.HerokuCLI
   
   # macOS
   brew tap heroku/brew && brew install heroku
   ```

3. **نشر المشروع**
   ```bash
   heroku login
   heroku create your-app-name
   git push heroku main
   ```

4. **إعداد متغيرات البيئة**
   ```bash
   heroku config:set NODE_ENV=production
   ```

### 4. DigitalOcean (مدفوع - تحكم كامل)

#### المميزات:
- ✅ تحكم كامل
- ✅ أداء عالي
- ✅ مرونة في الإعداد
- ✅ دعم قاعدة بيانات منفصلة

#### خطوات النشر:

1. **إنشاء Droplet**
   - اذهب إلى [digitalocean.com](https://digitalocean.com)
   - أنشئ Droplet جديد
   - اختر Ubuntu 20.04

2. **إعداد السيرفر**
   ```bash
   # تحديث النظام
   sudo apt update && sudo apt upgrade -y
   
   # تثبيت Node.js
   curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
   sudo apt-get install -y nodejs
   
   # تثبيت PM2
   sudo npm install -g pm2
   ```

3. **نشر المشروع**
   ```bash
   # نسخ المشروع
   git clone https://github.com/yourusername/whatsjob-bot.git
   cd whatsjob-bot
   
   # تثبيت المكتبات
   npm install
   
   # تهيئة قاعدة البيانات
   npm run init-db
   
   # تشغيل التطبيق
   pm2 start server/server.js --name "whatsjob-bot"
   pm2 startup
   pm2 save
   ```

## 🔧 إعدادات مهمة للنشر

### 1. ملف Procfile (لـ Heroku)
```bash
# إنشاء ملف Procfile
web: npm start
```

### 2. ملف railway.json (لـ Railway)
```json
{
  "build": {
    "builder": "NIXPACKS"
  }
}
```

### 3. ملف render.yaml (لـ Render)
```yaml
services:
  - type: web
    name: whatsjob-bot
    env: node
    buildCommand: npm install
    startCommand: npm start
    envVars:
      - key: NODE_ENV
        value: production
```

### 4. إعدادات قاعدة البيانات

#### للاستضافة المحلية:
```javascript
// في server/server.js
const dbPath = './db/jobs.db';
```

#### للسيرفر:
```javascript
// في server/server.js
const dbPath = process.env.DB_PATH || './db/jobs.db';
```

## 🔒 إعدادات الأمان

### 1. متغيرات البيئة
```bash
# إنشاء ملف .env
NODE_ENV=production
PORT=3000
DB_PATH=./db/jobs.db
```

### 2. حماية الملفات
```bash
# تأكد من وجود .gitignore
node_modules/
.env
.wwebjs_auth/
db/jobs.db
```

### 3. إعدادات CORS
```javascript
// في server/server.js
app.use(cors({
  origin: process.env.ALLOWED_ORIGINS?.split(',') || ['http://localhost:3000'],
  credentials: true
}));
```

## 📊 مراقبة الأداء

### 1. PM2 (لـ DigitalOcean)
```bash
# مراقبة التطبيق
pm2 status
pm2 logs whatsjob-bot
pm2 monit
```

### 2. Logs (لجميع المنصات)
```bash
# مراقبة السجلات
npm run dev
# أو
tail -f logs/app.log
```

## 🚨 استكشاف الأخطاء

### مشاكل شائعة:

1. **خطأ في البورت**
   ```bash
   # تأكد من إعداد متغير PORT
   PORT=3000 npm start
   ```

2. **خطأ في قاعدة البيانات**
   ```bash
   # إعادة تهيئة قاعدة البيانات
   npm run init-db
   ```

3. **خطأ في المكتبات**
   ```bash
   # إعادة تثبيت المكتبات
   npm install
   ```

## 📞 الدعم

إذا واجهت أي مشاكل في النشر:

1. **راجع السجلات** في لوحة التحكم
2. **تحقق من متغيرات البيئة**
3. **تأكد من إعدادات البورت**
4. **راجع ملف README.md**

---

**ملاحظة:** تأكد من اختبار التطبيق محلياً قبل النشر. 