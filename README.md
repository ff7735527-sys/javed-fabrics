# Javed Fabrics — free-tier starter

This is a fresh multi-page storefront and separate admin portal, designed to connect to a new Supabase project. It is a starter project, not a deployed/live website yet.

## Pages
- `/` Home (SALE SALE SALE, MOST WANTED, NEW ARRIVALS)
- `/shop` Product catalogue, search and category filter
- `/about` About
- `/contact` Contact / WhatsApp
- `/cart` Cart and checkout
- `/admin` Separate admin sign-in, product and order management

The starter includes demo product cards until a Supabase project is connected. Demo products are not real inventory.

## Free services
- Frontend hosting: Cloudflare Pages free plan (subject to its limits and terms).
- Database/auth: Supabase free plan (subject to quotas, inactivity and terms).
- Address: a free `*.pages.dev` subdomain. A custom `.pk` domain is not free.
- No paid subscription is required by this code, but free plans can change and have limits.

## Setup (one-time)
1. Create a free Supabase project at https://supabase.com.
2. Open SQL Editor in Supabase and run all of `supabase/schema.sql`.
3. In Supabase Authentication, create your own admin user (email + strong password).
4. In Authentication > Users, copy that user's UUID. In SQL Editor run:
   `insert into public.admins(user_id) values ('YOUR-USER-UUID');`
5. In Project Settings > API, copy Project URL and anon/public key.
6. Copy `.env.example` to `.env` and fill in the URL, anon key and WhatsApp number. Never put a service-role key in frontend code.
7. Install Node.js, then run:
   `npm install`
   `npm run dev`
8. For Cloudflare Pages: push this folder to a GitHub repository, create a Pages project from that repository, set build command `npm run build`, output directory `dist`, and add the same three environment variables in Pages settings. Deploy.
9. The free public site address will be like `your-project.pages.dev`. Choose `javedfabrics.pages.dev` if Cloudflare confirms it is available.

## Before launch
- Replace demo images and sample products with your own real product photos and prices.
- Send the exact Facebook, YouTube, Instagram and TikTok URLs so they can be linked.
- Add product image uploads using Supabase Storage or another free image host if desired. This starter currently accepts image URLs in Admin.
- Test a complete order and admin status update before sharing the website.
- Add shipping charges, return/exchange policy, privacy policy and terms before taking real orders.

## Important security note
Run the SQL exactly as provided. The admin portal only permits product/order management for user IDs listed in `public.admins`. Never expose Supabase service-role keys in the website.
