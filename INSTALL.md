# تثبيت وتشغيل FASLAWY

## المتطلبات

- Node.js 20 أو أحدث
- مشروع Supabase جديد من حسابك (لا يوجد مشروع ثابت مطلوب)
- مفتاح Supabase عام للواجهة
- مفتاح Supabase سري للخادم فقط

## تشغيل محلي

```bash
npm ci --legacy-peer-deps
cp .env.example .env
# املأ القيم السرية في .env محليًا فقط
npm run lint
npm test
npm run build
npm start
```

يفتح التطبيق على `http://localhost:3000`.

## متغيرات البيئة

- `VITE_SUPABASE_URL`: رابط المشروع.
- `VITE_SUPABASE_ANON_KEY`: المفتاح العام/Publishable key، ويمكن أن يصل إلى المتصفح.
- `SUPABASE_SERVICE_ROLE_KEY`: مفتاح Secret للخادم فقط؛ لا تضعه تحت `VITE_` ولا ترفعه إلى GitHub.
- `FASLAWY_SESSION_SECRET`: قيمة عشوائية طويلة لجلسات الخادم عند استخدام fallback المحلي.
- `APP_URL`: عنوان التشغيل العام عند الحاجة.
- `FASLAWY_DATABASE_MODE`: استخدم `supabase` للإنتاج، و`sqlite` للاختبارات المحلية فقط.
- `NODE_ENV`: استخدم `production` على الاستضافة.
- `PORT`: المنفذ، وقيمته الافتراضية `3000`.

## تشغيل Docker

```bash
docker build -t faslawy .
docker run --rm -p 3000:3000 \
  -e FASLAWY_DATABASE_MODE="supabase" \
  -e NODE_ENV="production" \
  -e VITE_SUPABASE_URL="https://YOUR_PROJECT_REF.supabase.co" \
  -e VITE_SUPABASE_ANON_KEY="..." \
  -e SUPABASE_SERVICE_ROLE_KEY="..." \
  -e FASLAWY_SESSION_SECRET="..." \
  faslawy
```

الأسرار تُمرر وقت التشغيل فقط. لا تنسخ ملف `.env` إلى الصورة ولا ترفعه إلى GitHub.

## قاعدة البيانات

لا تشغّل `supabase/seed_test_only.sql` على قاعدة الإنتاج. شغّل migrations من `001` إلى `007` بالترتيب ثم `storage_policies.sql`. هذه الملفات لا تعتمد على مشروع ثابت، وأي تعديل جديد يجب أن يكون إضافيًا وآمنًا ولا يحذف جداول أو بيانات.
