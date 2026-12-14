# Giftly 🎁

موقع تهاني وهدايا تفاعلي. أي حد يصمم تهنئة، يحفظها، ياخد لينك زي `/gift/abc12345`، والمستلم يفتحه من غير حساب.
الموقع static (HTML واحد) والبيانات والملفات على Supabase، فمفيش build ولا سيرفر.

## الإعداد (حوالي 10 دقايق)

1. اعملي مشروع مجاني على https://supabase.com
2. افتحي **SQL Editor** والصقي محتوى `supabase.sql` واضغطي Run (بيعمل الجدول وbucket الصور والصوت وصلاحيات الأمان).
3. من **Project Settings > API** انسخي `Project URL` و`anon public key` وحطيهم في `config.js`.
4. ارفعي الفولدر ده على GitHub.
5. انشريه على **Vercel** (Add New > Project > اختاري الريبو، من غير أي build settings) أو **Netlify**.
   ملفات `vercel.json` و`_redirects` بتخلي روابط `/gift/xxxx` تشتغل.

## تجربة محلية

    npx serve -s .

## ملاحظات

- الـ anon key عادي يتنشر؛ الحماية جاية من الـ policies في `supabase.sql`.
- التعديل بيتم بـ token سري متخزن على جهاز اللي عمل التهنئة (في المتصفح). لو مسح بيانات المتصفح مش هيقدر يعدّل القديمة، لكن اللينكات تفضل شغالة.
- حدود الملفات: صور 10MB، صوت 15MB. أي حد يقدر يرفع، فلو الموقع كبر فكري في rate limiting أو تسجيل دخول للمنشئين (Supabase Auth) ومراجعة المحتوى.
- الخطوط من Google Fonts وSupabase JS من jsDelivr.
