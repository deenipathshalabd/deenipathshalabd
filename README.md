# Deeni Pathshala BD — Website Starter

This is the first responsive website starter based on the approved mockup direction:
- Deep Emerald Green, Warm Cream, Champagne Gold
- Original uploaded logo included at `assets/logo.jpg`
- Home, About, Courses, Teachers, Reviews, Video Library, PDF Library, Contact and Free Trial sections
- Mobile responsive layout
- Free Trial form currently opens WhatsApp with the application details
- Admin entry page at `admin.html`

## Important before publishing
This is a front-end starter, not a fully connected CMS yet. Course cards currently say “Set your price”; add your real monthly USD and BDT prices before launch. Teacher profiles and reviews are placeholders and must be replaced with real, permissioned information. Video and PDF entries are placeholders.

## Hosting
Recommended: Cloudflare Pages. Upload the project to a GitHub repository and connect that repository to Cloudflare Pages. The site can use a `*.pages.dev` subdomain for free. A custom `.com` domain usually costs money.

## CMS / Admin
To make the Admin Panel fully functional:
1. Create a Supabase project.
2. Create the tables and storage bucket described in `supabase-schema.sql`.
3. Enable Supabase Auth and create your own admin user.
4. Add row-level security policies so only authenticated admins can insert/update/delete records.
5. Integrate the Supabase client into `admin.html` and public pages.
6. Never expose a Supabase `service_role` key in browser code. Only the public anon/publishable key may be used with correct RLS policies.

## Free Trial form
At present the form opens WhatsApp to `+8801988076357`. For a production CMS, connect the form to a Supabase `trial_applications` table and optionally send email notifications.

## Pricing
Both USD and BDT are supported in the content plan. Store each price separately in the database and update them manually, rather than relying on an unverified exchange rate.
