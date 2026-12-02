# Harmain Sarhadi — Portfolio

Premium animated React + Vite portfolio with Supabase-powered image gallery and private admin upload form.

## Local preview
1. Install Node.js 20+.
2. Run `npm install` then `npm run dev`.
3. Open the local URL shown in the terminal.

## Enable permanent uploads
1. Create a Supabase project at supabase.com.
2. In `supabase.sql`, replace EVERY `YOUR_ADMIN_EMAIL` with your intended admin email. Run the script in Supabase SQL Editor once. If you rerun it after policies exist, you may need to drop existing policies first.
3. In Supabase Authentication > Users, create your admin user with that email and a strong password. Do not disable RLS or allow anonymous writes.
4. Copy `.env.example` to `.env.local` and set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` from Supabase Project Settings > API. The anon/publishable key is public; NEVER use a service-role/secret key in the browser.
5. Start the site, scroll to footer, click ADMIN, log in and upload your design images. Files are limited to 10 MB and PNG/JPEG/WebP/GIF.

## Deploy to Vercel
1. Push this folder to a private or public GitHub repository. Do not commit `.env.local`.
2. On vercel.com select Add New > Project and import the repository.
3. Framework: Vite. Build command: `npm run build`. Output directory: `dist`.
4. In Vercel Project Settings > Environment Variables add the same `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` values. Redeploy if you add variables after deployment.
5. Visit the generated Vercel URL. Admin login and gallery uploads will persist in Supabase across deployments.

## Customize
- Edit name, project details, copy and links in `src.jsx`.
- Edit typography, colors and animations in `style.css`.
- The CV is publicly downloadable via the About section. It includes personal contact details; remove `public/Harmain-Sarhadi-CV.pdf` and the CV link in `src.jsx` if you do not want to publish those details.
- Project website links are based on the resume; verify live sites before showcasing them.

## Notes
- Gallery starts empty intentionally: no fabricated client work.
- Admin access is secured by Supabase Auth and email-based RLS policies, not just by hiding the login button.
- This is a production-oriented starter, not a guarantee of fully audited security. Before a public launch, review Supabase policies and authentication settings.

## Cinematic redesign
The hero uses an original generated concept artwork, not a screenshot of a functional UI. The miniature projects within the artwork are decorative concepts; actual uploaded work remains in the Supabase gallery. Existing Supabase settings and database should be reused rather than recreated. The homepage CTA opens the real project gallery; no showreel video was supplied. The hero image is bundled locally.
