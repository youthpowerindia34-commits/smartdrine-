# Smart Dine — GitHub → Vercel → Cloudflare

यह static HTML project है। इसमें कोई npm build command जरूरी नहीं है।

## 1) GitHub पर अपलोड
1. GitHub में नया repository बनाएं: `smart-dine-sagar`.
2. Repository को Public या Private चुनें (Private बेहतर है)।
3. इस ZIP को Extract करें।
4. Extract किए गए `smart_dine_github_vercel` फोल्डर के अंदर की सभी फाइलें और folders repository के ROOT में upload करें।
5. सुनिश्चित करें कि `index.html`, `admin.html`, `customer.html`, `kitchen.html`, `waiter.html` और `vercel.json` repository के root में दिखें।
6. Commit changes करें।

## 2) Vercel पर Deploy
1. Vercel में उसी GitHub account से Sign in करें।
2. Add New → Project चुनें।
3. `smart-dine-sagar` repository Import करें।
4. Framework Preset: Other चुनें।
5. Build Command खाली रखें। Output Directory `.` रखें (या default root रहने दें)। Install Command खाली रखें।
6. Deploy दबाएं।
7. Deploy के बाद ये routes जाँचें: `/`, `/admin`, `/kitchen`, `/staff`, `/customer`.

## 3) Cloudflare Domain/DNS (अगर अपना domain जोड़ना है)
1. Vercel Project → Settings → Domains में अपना domain add करें।
2. Vercel जो DNS records बताए, वही Cloudflare → DNS में डालें। अंदाज से record न बनाएं।
3. शुरुआती setup में Cloudflare DNS record को DNS only (grey cloud) रखें; Vercel पर domain verify और SSL active होने के बाद जरूरत हो तो proxy setting बदलें।
4. Cloudflare में SSL/TLS mode Full (strict) रखें जब origin certificate active हो।
5. Vercel में domain Verified और HTTPS active दिखना चाहिए।

## 4) Supabase Auth URL
नए Vercel domain को Supabase → Authentication → URL Configuration में जोड़ें:
- Site URL: आपका मुख्य Vercel domain
- Redirect URLs: `https://YOUR-VERCEL-DOMAIN/*`
पुराना domain हटाने से पहले login/redirect test कर लें।

## 5) Important
- Supabase publishable/anon key frontend में रह सकती है; service_role/secret key कभी GitHub या HTML में न डालें।
- SQL files `sql/` folder में reference के लिए हैं। इन्हें Vercel पर deploy करने की जरूरत नहीं; केवल वही SQL Supabase SQL Editor में चलाएं जिसकी जरूरत हो।
- `menu-sample-photos/` में temporary category sample photos हैं। ये अपने-आप Supabase Storage में upload नहीं होतीं। पहले `menu-photos` bucket में upload करें, फिर `sql/apply_menu_sample_photos.sql` चलाएं।
- AI sample photos category-wise हैं, हर अलग dish की exact photo नहीं। Original restaurant photos मिलने पर इन्हें बदलें।
- यह package live Vercel/Supabase पर deploy या integration-tested नहीं है। Deploy के बाद mobile/desktop, login, QR, order, kitchen, waiter और payment flow test करें।
