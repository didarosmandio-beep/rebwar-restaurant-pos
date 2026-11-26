# Rebwar Restaurant & Kebab — Next.js Full-Stack POS & Management System (Supabase Edition)

Complete Next.js 14 (App Router) system for **Rebwar Restaurant & Kebab (چێشتخانە و کەبابی ڕێبوار)** with all 11 modules, 516 reviewed Kurdish Sorani + English translations, **Supabase PostgreSQL + Realtime multi-device sync**, PWA manifest, and `/api/print-kot` LAN TCP 9100 thermal printer endpoint.

## 1. Supabase Setup (2 Minutes)
1. Create a free project at [supabase.com](https://supabase.com).
2. Open **SQL Editor** in the left menu -> **New query** -> paste the contents of `supabase_setup.sql` -> click **Run**.
3. Go to **Project Settings -> API** and copy:
   - **Project URL** (`NEXT_PUBLIC_SUPABASE_URL`)
   - **anon public key** (`NEXT_PUBLIC_SUPABASE_ANON_KEY`)

## 2. Deploy via GitHub + Vercel (No `npm` Needed Locally)
1. Upload this folder to a GitHub repository.
2. Import the repository at [vercel.com](https://vercel.com).
3. Add `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` under **Environment Variables** and click **Deploy**.

## Default 6-Digit Login Codes
- **Owner:** `111111`
- **Manager:** `222222`
- **Cashier:** `333333`
- **Waiter:** `444444` (Locked to Waiter Tablet Mode)
- **Kitchen / KDS:** `555555` (Locked to Kitchen Display System)
