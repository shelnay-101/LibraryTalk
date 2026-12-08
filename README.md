# Library Talk – deploy on Vercel + Supabase

Files in this folder:
- index.html – the web app
- config.js – your Supabase address and key (edit this)
- supabase-setup.sql – creates the table, storage bucket and access rules

## 1. Set up Supabase
1. Go to https://supabase.com, sign in, and click New project.
2. Open SQL Editor → New query, paste all of supabase-setup.sql, and click Run.
3. Open Authentication → Sign In / Providers (Email) and turn OFF "Allow new users to sign up".
   Important: any signed-in user can upload and delete, so only staff should have accounts.
4. Open Authentication → Users → Add user → Create new user, and add each staff email and password.
5. Open Project Settings → API (or Data API / API Keys) and copy the Project URL and the anon public key.

## 2. Edit config.js
Replace YOUR-PROJECT-ID and YOUR-ANON-PUBLIC-KEY with the values you copied.
The anon key is meant to be public; the access rules in the SQL file protect your data.
Never put the service_role key in this file.

## 3. Deploy on Vercel
Option A (no coding tools): go to https://vercel.com, sign in, Add New → Project,
and upload this folder (or push it to a GitHub repository and import it).
Framework preset: Other. No build command is needed.
Option B (command line): run `npx vercel` inside this folder.

## 4. Add your issues
Open your Vercel link, click "สำหรับเจ้าหน้าที่", sign in with a staff account,
and upload each PDF (oldest issue first, so the newest appears at the top).

## 5. Link from e-library.siam.edu
Ask the web team to add a Library Talk banner linking to your Vercel address,
or to point a university subdomain (e.g. librarytalk.siam.edu) at the Vercel project.
